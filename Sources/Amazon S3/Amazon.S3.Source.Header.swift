import Amazon_Signature
public import Coder
public import HTTP
public import HTTP_Router
import IETF_RFC_3986
public import IETF_RFC_9110

extension Amazon.S3.Source {
    @frozen public struct Header: Hashable {
        public init() {}
    }
}

extension Amazon.S3.Source.Header {
    static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "x-amz-copy-source") }
}

extension Amazon.S3.Source.Header: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = Amazon.S3.Source

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Request) throws(HTTP.Router.Error) -> Amazon.S3.Source {
        guard let text = input.headers[Self.field].first?.text else { throw .mismatch }
        let parts = text.drop(while: { $0 == "/" }).split(separator: "/", maxSplits: 1, omittingEmptySubsequences: false)
        guard parts.count == 2, !parts[0].isEmpty, let key = Amazon.S3.Key(String(decoding: IETF.RFC.`3986`.percentDecode(parts[1].utf8), as: UTF8.self)) else {
            throw .malformed
        }
        input.headers.remove(Self.field)
        return Amazon.S3.Source(bucket: String(parts[0]), key: key)
    }

    public func serialize(_ output: Amazon.S3.Source, into buffer: inout HTTP.Router.Request) throws(HTTP.Router.Error) {
        let text = "/" + output.bucket + "/" + Amazon.Signature.escaped(output.key.description, slash: .kept)
        buffer.headers.remove(Self.field)
        buffer.headers.append(HTTP.Field(name: Self.field, value: .init(unchecked: text)))
    }
}
