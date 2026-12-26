import Amazon_S3
import Amazon_S3_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Amazon.S3.Holding Tests` {}

extension `Amazon.S3.Holding Tests` {
    static func api(_ held: Amazon.S3.Holding) -> Amazon.S3.API {
        Amazon.S3.API(sending: { await held.answer($0) })
    }

    static let absent = Amazon.S3.Failure.refused(.notFound, reason: .init(code: "NoSuchKey", message: "The specified key does not exist."))

    @Test(.timeLimit(.minutes(1)))
    func `a listing of none, of one page and of several holds each key and group once, in order`() async throws {
        let odd = ["a&<b>\"'.txt", "a b+c%25?#=.txt", "dir/x", "dir/y", "é\r.txt"]
        let s3 = Self.api(Amazon.S3.Holding(["films": Dictionary(uniqueKeysWithValues: odd.map { ($0, bytes("1")) })]))

        let none = try await s3.listObjectsV2(bucket: "films", .init(prefix: "none"), .init()).body
        #expect(none.contents == nil && none.commonPrefixes == nil)

        let whole = try await s3.listObjectsV2(bucket: "films", .init(delimiter: "/"), .init()).body
        #expect(whole.contents?.map(\.key) == ["a b+c%25?#=.txt", "a&<b>\"'.txt", "é\r.txt"])
        #expect(whole.commonPrefixes?.map(\.prefix) == ["dir/"])
        #expect(try whole.next() == nil)

        var seen: [String] = []
        var pages = 0
        var continuation: String?
        repeat {
            let page = try await s3.listObjectsV2(bucket: "films", .init(delimiter: "/", maxKeys: 1, continuationToken: continuation), .init()).body
            seen += (page.contents ?? []).compactMap(\.key) + (page.commonPrefixes ?? []).compactMap(\.prefix)
            continuation = try page.next()
            pages += 1
        } while continuation != nil && pages < 10
        #expect(seen == ["a b+c%25?#=.txt", "a&<b>\"'.txt", "dir/", "é\r.txt"])
        #expect(pages == 4)
    }

    @Test(.timeLimit(.minutes(1)))
    func `a copy carries the content, type and own metadata of its source`() async throws {
        let held = Amazon.S3.Holding(["films": ["a b": bytes("hello")], "copies": [:]])
        await held.describe("a b", in: "films", type: "video/mp4", metadata: ["take": "4"])
        let s3 = Self.api(held)

        let copy = Amazon.S3.Source(bucket: "films", key: "a b")
        #expect(try await s3.copyObject(bucket: "copies", key: "b", .init(copySource: copy.description)).body.eTag != nil)

        let reply = try await s3.getObject(bucket: "copies", key: "b", .init(), .init())
        #expect(reply.body == bytes("hello"))
        #expect(reply.headers.contentType == "video/mp4" && reply.headers.metadata == ["take": "4"])
        let gone = Amazon.S3.Source(bucket: "films", key: "gone")
        await #expect(throws: Self.absent) { try await s3.copyObject(bucket: "copies", key: "c", .init(copySource: gone.description)) }
    }

    @Test(.timeLimit(.minutes(1)))
    func `a refusal is read with S3's code and message, and that of a HEAD with its status alone`() async {
        let s3 = Self.api(Amazon.S3.Holding(["films": [:]]))

        await #expect(throws: Self.absent) { try await s3.getObject(bucket: "films", key: "gone", .init(), .init()) }
        await #expect(throws: Amazon.S3.Failure.refused(.notFound, reason: nil)) { try await s3.headObject(bucket: "films", key: "gone", .init(), .init()) }
        await #expect(throws: Amazon.S3.Failure.refused(.notFound, reason: .init(code: "NoSuchBucket", message: "The specified bucket does not exist"))) {
            try await s3.putObject(bucket: "gone", key: "a", .init(), .init(bytes("1")))
        }
        await #expect(throws: Amazon.S3.Failure.refused(.notImplemented, reason: .init(code: "NotImplemented", message: "The test double does not answer this call."))) {
            try await s3.getBucketCors(bucket: "films", .init())
        }
    }
}

extension `Amazon.S3.Holding Tests` {
    @Test(.timeLimit(.minutes(1)))
    func `an upload in parts joins them in the order of their tags`() async throws {
        let held = Amazon.S3.Holding(["films": [:]])
        let s3 = Self.api(held)

        let upload = try await Amazon.S3.Upload.start("a", in: "films", over: s3)
        let second = try await upload.send(bytes("world"), part: 2, over: s3)
        let first = try await upload.send(bytes("hello "), part: 1, over: s3)
        await #expect(throws: Amazon.S3.Failure.refused(.badRequest, reason: .init(code: "InvalidPart", message: "One or more of the specified parts could not be found."))) {
            try await upload.finish(tags: [first, "\"other\""], over: s3)
        }
        try await upload.finish(tags: [first, second], over: s3)
        #expect(await held.buckets == ["films": ["a": bytes("hello world")]])

        let unknown = Amazon.S3.Failure.refused(.notFound, reason: .init(code: "NoSuchUpload", message: "The specified upload does not exist."))
        await #expect(throws: unknown) { try await upload.abandon(over: s3) }
        let other = try await Amazon.S3.Upload.start("b", in: "films", over: s3)
        try await other.abandon(over: s3)
        await #expect(throws: unknown) { try await other.send(bytes("1"), part: 1, over: s3) }
    }

    @Test
    func `the tags of a finish are numbered from one, and escaped`() throws {
        let call = Amazon.S3.API.Call.completeMultipartUpload(
            bucket: "films",
            key: "a",
            .init(uploadId: "1"),
            .init(),
            .init(parts: [.init(eTag: "\"a&<>\"", partNumber: 1), .init(eTag: "\"b\"", partNumber: 2)])
        )
        let content = text(try Amazon.S3.API.router.request(for: call).content)

        #expect(content.contains("<Part><ETag>\"a&amp;&lt;"))
        #expect(content.contains("<ETag>\"b\"</ETag><PartNumber>2</PartNumber></Part></CompleteMultipartUpload>"))
        #expect(try Amazon.S3.API.Laws.reads(call))
    }
}
