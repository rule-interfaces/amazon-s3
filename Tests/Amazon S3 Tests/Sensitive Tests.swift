import Amazon_S3
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Sensitive Tests` {}

extension `Sensitive Tests` {
    static let secret = "hunter2"

    static func expectHidden(_ value: Any, _ location: SourceLocation = #_sourceLocation) {
        for text in printed(value) {
            #expect(!text.contains(secret), sourceLocation: location)
            #expect(text.contains("hidden"), sourceLocation: location)
        }
    }

    @Test
    func `a request that holds a customer's key prints none of it, and sends it`() throws {
        let calls: [Amazon.S3.API.Call] = [
            .getObject(bucket: "films", key: "a", .init(), .init(sseCustomerKey: Self.secret)),
            .putObject(bucket: "films", key: "a", .init(sseCustomerKey: Self.secret, sseKmsKeyId: Self.secret), .init(bytes("1"))),
            .copyObject(bucket: "films", key: "a", .init(copySource: "/films/b", copySourceSseCustomerKey: Self.secret)),
        ]
        for call in calls {
            Self.expectHidden(call)
            #expect(try Amazon.S3.API.router.request(for: call).headers.contains { $0.value.description == Self.secret })
        }
    }

    @Test
    func `the credentials of a session are given, and printed nowhere`() async throws {
        let body =
            "<CreateSessionResult><Credentials><SessionToken>\(Self.secret)</SessionToken><SecretAccessKey>\(Self.secret)</SecretAccessKey>"
            + "<AccessKeyId>AKIA</AccessKeyId><Expiration>2026-12-26T12:00:00Z</Expiration></Credentials></CreateSessionResult>"
        let s3 = Amazon.S3.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            HTTP.Router.Response(status: .ok, content: bytes(body))
        })

        let session = try await s3.createSession(bucket: "films", .init()).body
        #expect(session.credentials.secretAccessKey == Self.secret)
        Self.expectHidden(session)
    }
}
