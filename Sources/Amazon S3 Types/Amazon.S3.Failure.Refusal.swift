import Byte
public import Coder
public import HTTP
public import HTTP_Router
import HTTP_Router_XML
public import IETF_RFC_9110
import XML

extension Amazon.S3.Failure {
    @frozen public struct Refusal: Hashable, Sendable {
        public let withinSuccess: Bool

        public init(withinSuccess: Bool = false) {
            self.withinSuccess = withinSuccess
        }
    }
}

extension Amazon.S3.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Amazon.S3.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Amazon.S3.Failure {
        let isSuccess = input.status.isSuccessful
        guard !isSuccess || withinSuccess else { throw .mismatch }
        let reason = Self.reason(in: input.content ?? [])
        guard !isSuccess || reason != nil else { throw .mismatch }
        input.content = nil
        return .refused(input.status, reason: reason)
    }

    public func serialize(_ output: Amazon.S3.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let reason) = output else { throw .unprintable }
        buffer.status = status
        buffer.content = nil
        buffer.headers.remove(.contentType)
        guard let reason else { return }
        do throws(XML.Error) {
            var content: [Byte] = []
            try Self.document.serialize(reason, into: &content)
            buffer.content = content
        } catch {
            throw .unprintable
        }
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/xml")))
    }

    static func reason(in content: [Byte]) -> Amazon.S3.Failure.Reason? {
        var text = Array(content.drop { [0x20, 0x09, 0x0D, 0x0A].contains($0.bitPattern) })
        guard !text.isEmpty else { return nil }
        do throws(XML.Error) {
            return try document.parse(&text)
        } catch {
            return nil
        }
    }

    static var document: HTTP.Body.XML<Amazon.S3.Failure.Reason> { .init(Amazon.S3.Failure.Reason.markup, as: "Error") }
}
