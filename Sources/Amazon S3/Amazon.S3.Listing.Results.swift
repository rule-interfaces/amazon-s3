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
        var document = Amazon.S3.Document(capacity: Self.capacity(of: output))
        document.write("<ListBucketResult xmlns=\"http://s3.amazonaws.com/doc/2006-03-01/\">")
        document.write("<IsTruncated>")
        document.write(output.next == nil ? "false" : "true")
        document.write("</IsTruncated>")
        if let next = output.next {
            document.write("<NextContinuationToken>")
            Amazon.S3.Upload.escape(next, into: &document)
            document.write("</NextContinuationToken>")
        }
        for entry in output.entries {
            document.write("<Contents><Key>")
            Amazon.S3.Upload.escape(entry.key.description, into: &document)
            document.write("</Key><LastModified>")
            document.write(Amazon.Signature.Moment(epoch: .seconds(entry.modified.seconds)).extended)
            document.write("</LastModified><ETag>")
            Amazon.S3.Upload.escape(entry.tag, into: &document)
            document.write("</ETag><Size>")
            document.write(entry.size.description)
            document.write("</Size></Contents>")
        }
        for prefix in output.prefixes {
            document.write("<CommonPrefixes><Prefix>")
            Amazon.S3.Upload.escape(prefix, into: &document)
            document.write("</Prefix></CommonPrefixes>")
        }
        document.write("</ListBucketResult>")
        buffer.status = .ok
        buffer.headers.remove(.contentType)
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/xml")))
        buffer.content = document.bytes
    }

    private static func capacity(of page: Amazon.S3.Listing.Page) -> Int {
        var capacity = 160 + 6 * (page.next?.utf8.count ?? 0)
        for entry in page.entries { capacity += 160 + 6 * (entry.key.description.utf8.count + entry.tag.utf8.count) }
        for prefix in page.prefixes { capacity += 64 + 6 * prefix.utf8.count }
        return capacity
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
