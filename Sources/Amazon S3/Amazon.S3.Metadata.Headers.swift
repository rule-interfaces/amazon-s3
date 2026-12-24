import Cardinal
public import Coder
public import HTTP
public import HTTP_Router
import IETF_RFC_5322
public import IETF_RFC_9110
import Time

extension Amazon.S3.Metadata {
    @frozen public struct Headers {
        public init() {}
    }
}

extension Amazon.S3.Metadata.Headers {
    private static func set(_ name: IETF.RFC.`9110`.Field.Name, to value: String, in response: inout HTTP.Router.Response) {
        response.headers.remove(name)
        response.headers.append(HTTP.Field(name: name, value: .init(unchecked: value)))
    }

    static var prefix: String { "x-amz-meta-" }

    static var length: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Content-Length") }

    static var modified: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Last-Modified") }
}

extension Amazon.S3.Metadata.Headers: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Amazon.S3.Metadata

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Amazon.S3.Metadata {
        guard input.status.isSuccessful else { throw .mismatch }
        guard
            let size = input.headers[Self.length].first.flatMap({ UInt($0.text) }),
            let tag = input.headers[Amazon.S3.Upload.Receipt.field].first?.text,
            let date = input.headers[Self.modified].first?.text
        else { throw .malformed }
        let instant: Time.Instant
        do throws(IETF.RFC.`5322`.DateTime.Error) {
            instant = Time.Instant(secondsSinceUnixEpoch: Int64(try IETF.RFC.`5322`.DateTime(date).secondsSinceEpoch))
        } catch {
            throw .malformed
        }
        let type = input.headers[.contentType].first?.text
        var user: [String: String] = [:]
        for field in input.headers {
            let name = field.name.description.lowercased()
            if name.hasPrefix(Self.prefix) { user[String(name.dropFirst(Self.prefix.count))] = field.value.description }
        }
        for name in [Self.length, Self.modified, Amazon.S3.Upload.Receipt.field, .contentType] { input.headers.remove(name) }
        for name in user.keys { input.headers.remove(IETF.RFC.`9110`.Field.Name(unchecked: Self.prefix + name)) }
        input.content = nil
        return Amazon.S3.Metadata(size: Cardinal(size), type: type, tag: tag, modified: instant, user: user)
    }

    public func serialize(_ output: Amazon.S3.Metadata, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        let date = IETF.RFC.`5322`.DateTime(secondsSinceEpoch: Int(output.modified.seconds)).description
        buffer.status = .ok
        Self.set(Self.length, to: output.size.description, in: &buffer)
        Self.set(Amazon.S3.Upload.Receipt.field, to: output.tag, in: &buffer)
        Self.set(Self.modified, to: date, in: &buffer)
        if let type = output.type { Self.set(.contentType, to: type, in: &buffer) }
        for (name, value) in output.user.sorted(by: { $0.key < $1.key }) {
            Self.set(IETF.RFC.`9110`.Field.Name(unchecked: Self.prefix + name), to: value, in: &buffer)
        }
        buffer.content = nil
    }
}

extension Amazon.S3.Metadata.Headers: Swift.Equatable {}
extension Amazon.S3.Metadata.Headers: Swift.Hashable {}
