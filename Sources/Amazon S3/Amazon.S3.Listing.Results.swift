import Amazon_Signature
import Byte
import Cardinal
public import Coder
public import HTTP
public import HTTP_Router
import IETF_RFC_3339
public import IETF_RFC_9110
import Time
import W3C_XML

extension Amazon.S3.Listing {
    @frozen public struct Results {
        public init() {}
    }
}

extension Amazon.S3.Listing.Results: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Amazon.S3.Listing.Page

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Amazon.S3.Listing.Page {
        guard input.status.isSuccessful else { throw .mismatch }
        let root: W3C.XML.Element
        do throws(W3C.XML.Parse.Error) {
            root = try W3C.XML.Document((input.content ?? []).map(\.bitPattern)).root
        } catch {
            throw .malformed
        }
        guard root.name.local == "ListBucketResult" else { throw .malformed }
        var entries: [Amazon.S3.Listing.Entry] = []
        for element in root.children("Contents") {
            guard
                let key = element.child("Key").flatMap({ Amazon.S3.Key($0.textContent) }),
                let size = element.child("Size").flatMap({ UInt($0.textContent) }),
                let tag = element.child("ETag")?.textContent,
                let date = element.child("LastModified")?.textContent
            else { throw .malformed }
            entries.append(.init(key: key, size: Cardinal(size), tag: tag, modified: try Self.instant(date)))
        }
        var prefixes: [String] = []
        for element in root.children("CommonPrefixes") {
            guard let prefix = element.child("Prefix")?.textContent else { throw .malformed }
            prefixes.append(prefix)
        }
        var next: String?
        if root.child("IsTruncated")?.textContent == "true" {
            guard let token = root.child("NextContinuationToken")?.textContent else { throw .malformed }
            next = token
        }
        input.content = nil
        return Amazon.S3.Listing.Page(entries: entries, prefixes: prefixes, next: next)
    }

    public func serialize(_ output: Amazon.S3.Listing.Page, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        var text = "<ListBucketResult xmlns=\"http://s3.amazonaws.com/doc/2006-03-01/\">"
        text += "<IsTruncated>" + (output.next == nil ? "false" : "true") + "</IsTruncated>"
        if let next = output.next { text += "<NextContinuationToken>" + Amazon.S3.Upload.escaped(next) + "</NextContinuationToken>" }
        for entry in output.entries {
            text += "<Contents><Key>" + Amazon.S3.Upload.escaped(entry.key.description) + "</Key><LastModified>"
            text += Amazon.Signature.Moment(epoch: .seconds(entry.modified.seconds)).extended
            text += "</LastModified><ETag>" + Amazon.S3.Upload.escaped(entry.tag) + "</ETag><Size>" + entry.size.description + "</Size></Contents>"
        }
        for prefix in output.prefixes {
            text += "<CommonPrefixes><Prefix>" + Amazon.S3.Upload.escaped(prefix) + "</Prefix></CommonPrefixes>"
        }
        text += "</ListBucketResult>"
        buffer.status = .ok
        buffer.headers.remove(.contentType)
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/xml")))
        buffer.content = text.utf8.map(Byte.init(bitPattern:))
    }

    static func instant(_ text: String) throws(HTTP.Router.Error) -> Time.Instant {
        do throws(IETF.RFC.`3339`.DateTime.Error) {
            return Time.Instant(try IETF.RFC.`3339`.DateTime(text))
        } catch {
            throw .malformed
        }
    }
}

extension Amazon.S3.Listing.Results: Swift.Equatable {}
extension Amazon.S3.Listing.Results: Swift.Hashable {}
