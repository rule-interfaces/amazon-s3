import Amazon_Event_Stream
import Amazon_S3
import Amazon_S3_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Stream Tests` {}

extension `Stream Tests` {
    static let query = Amazon.S3.API.Request.SelectObjectContent(
        expression: "SELECT * FROM S3Object",
        inputSerialization: .init(csv: .init()),
        outputSerialization: .init(csv: .init())
    )

    static func rows(_ events: [Amazon.EventStream.Event]) async throws -> [Amazon.S3.SelectObjectContentEventStream] {
        let content = try events.flatMap { try $0.message.bytes() }
        let s3 = Amazon.S3.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            HTTP.Router.Response(status: .ok, content: content)
        })
        var parts: [Amazon.S3.SelectObjectContentEventStream] = []
        for try await part in try await s3.selectObjectContent(bucket: "films", key: "a.csv", .init(), query) { parts.append(part) }
        return parts
    }

    static let records = Amazon.EventStream.Event.event("Records", payload: bytes("1,2\n"))
    static let stats = Amazon.EventStream.Event.event("Stats", payload: bytes("<Stats><BytesScanned>4</BytesScanned></Stats>"))

    @Test
    func `the rows of a query are given as they arrive, up to the end S3 states`() async throws {
        let parts = try await Self.rows([Self.records, Self.stats, .event("End")])

        #expect(parts.count == 3)
        #expect(parts[0] == .records(.init(payload: .init(bytes: bytes("1,2\n")))))
        #expect(parts[1] == .stats(.init(details: .init(bytesScanned: 4))))
    }

    @Test
    func `rows that stop before the end are cut, and throw`() async {
        await #expect(throws: (any Swift.Error).self) { try await Self.rows([Self.records]) }
    }

    @Test
    func `the query is a document of S3's namespace at the object's address`() throws {
        let call = Amazon.S3.API.Call.selectObjectContent(bucket: "films", key: "a.csv", .init(), Self.query)
        let request = try Amazon.S3.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/films/a.csv?select=&select-type=2")
        #expect(text(request.content).contains("<SelectObjectContentRequest xmlns=\"http://s3.amazonaws.com/doc/2006-03-01/\">"))
        #expect(try Amazon.S3.API.Laws.reads(call))
    }
}
