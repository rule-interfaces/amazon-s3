import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension Amazon.S3.Source {
    @frozen public struct Copied {
        public init() {}
    }
}

extension Amazon.S3.Source.Copied: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Void

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard input.status.isSuccessful else { throw .mismatch }
        input.content = nil
    }

    public func serialize(_ output: Void, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        buffer.status = .ok
        buffer.headers.remove(.contentType)
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/xml")))
        buffer.content = "<CopyObjectResult></CopyObjectResult>".utf8.map(Byte.init(bitPattern:))
    }
}

extension Amazon.S3.Source.Copied: Swift.Equatable {}
extension Amazon.S3.Source.Copied: Swift.Hashable {}
