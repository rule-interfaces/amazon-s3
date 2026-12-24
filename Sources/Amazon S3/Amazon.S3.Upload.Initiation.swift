import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension Amazon.S3.Upload {
    @frozen public struct Initiation {
        public init() {}
    }
}

extension Amazon.S3.Upload.Initiation: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Amazon.S3.Upload

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Amazon.S3.Upload {
        guard input.status.isSuccessful else { throw .mismatch }
        let text = String(decoding: (input.content ?? []).map(\.bitPattern), as: UTF8.self)
        guard
            let key = Amazon.S3.Failure.Refusal.element("Key", in: text),
            let id = Amazon.S3.Failure.Refusal.element("UploadId", in: text),
            !id.isEmpty
        else { throw .malformed }
        input.content = nil
        return Amazon.S3.Upload(key: key, id: id)
    }

    public func serialize(_ output: Amazon.S3.Upload, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        var document = Amazon.S3.Document(capacity: 128 + 6 * (output.key.utf8.count + output.id.utf8.count))
        document.write("<InitiateMultipartUploadResult><Key>")
        Amazon.S3.Upload.escape(output.key, into: &document)
        document.write("</Key><UploadId>")
        Amazon.S3.Upload.escape(output.id, into: &document)
        document.write("</UploadId></InitiateMultipartUploadResult>")
        buffer.status = .ok
        buffer.headers.remove(.contentType)
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/xml")))
        buffer.content = document.bytes
    }
}

extension Amazon.S3.Upload.Initiation: Swift.Equatable {}
extension Amazon.S3.Upload.Initiation: Swift.Hashable {}
