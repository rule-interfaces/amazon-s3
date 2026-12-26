import Amazon_S3
import Amazon_S3_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Synchronization
import Testing

@Suite struct `Amazon.S3.API Tests` {}

extension `Amazon.S3.API Tests` {
    @Test(arguments: try Example.all())
    func `each request and reply of the model is read and written as Amazon states it`(example: Example) async throws {
        // SAFETY: a Mutex, not an actor: it guards one short write and one read of this request, none across an await; no atomic holds it.
        let sent = Mutex<HTTP.Router.Request?>(nil)
        let s3 = Amazon.S3.API(sending: { (request: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            sent.withLock { $0 = request }
            return example.response
        })

        let answer = await HTTP.answer(example.request, with: s3)

        let request = try #require(sent.withLock { $0 })
        #expect(try Example.parts(of: request) == Example.parts(of: example.request))
        #expect(try Example.parts(of: answer) == Example.parts(of: example.response))
    }

    @Test
    func `the model gives 67 examples of 53 operations`() throws {
        let examples = try Example.all()

        #expect(examples.count == 67)
        #expect(Set(examples.map(\.operation)).count == 53)
    }

    @Test
    func `each address of a region is the one the model's rules give`() {
        #expect(Amazon.S3.origin(region: "eu-west-1") == "https://s3.eu-west-1.amazonaws.com")
        #expect(Amazon.S3.dualStackOrigin(region: "eu-west-1") == "https://s3.dualstack.eu-west-1.amazonaws.com")
        #expect(Amazon.S3.fipsOrigin(region: "us-east-1") == "https://s3-fips.us-east-1.amazonaws.com")
        #expect(Amazon.S3.bucketOrigin(bucket: "films", region: "eu-west-1") == "https://films.s3.eu-west-1.amazonaws.com")
    }
}

extension `Amazon.S3.API Tests` {
    @Test(arguments: [("films", ""), ("", "a"), ("", "films/a"), ("films", ".."), ("films", "../other/a"), ("films", "a/./b")])
    func `a name that would lead to another object, or to the bucket itself, is not sent`(bucket: String, key: String) async {
        let s3 = Amazon.S3.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            Issue.record("a request was sent")
            return HTTP.Router.Response(status: .noContent)
        })

        await #expect(throws: Amazon.S3.Failure.unreadable) { try await s3.deleteObject(bucket: bucket, key: key, .init(), .init()) }
    }

    @Test(arguments: ["films/a film, (4-5).mp4", "a//b", "/a", "a/", "a b+c%25?#=.txt", "é\r.txt", "..a"])
    func `a key of any form reads back`(key: String) throws {
        #expect(try Amazon.S3.API.Laws.reads(.getObject(bucket: "films", key: key, .init(), .init())))
        #expect(try Amazon.S3.API.Laws.reads(.deleteObject(bucket: "films", key: key, .init(), .init())))
    }

    @Test(arguments: [200, 500])
    func `a copy or a finish that answers with an error is refused, also with status 200`(code: Int) async {
        let error = "\n <?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<Error><Code>InternalError</Code><Message>Try again.</Message><RequestId>656c76696e67</RequestId></Error>"
        let s3 = Amazon.S3.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            HTTP.Router.Response(status: .init(code), content: bytes(error))
        })
        let refused = Amazon.S3.Failure.refused(.init(code), reason: .init(code: "InternalError", message: "Try again.", request: "656c76696e67"))

        await #expect(throws: refused) { try await s3.copyObject(bucket: "films", key: "a", .init(copySource: "/films/b")) }
        await #expect(throws: refused) { try await s3.completeMultipartUpload(bucket: "films", key: "a", .init(uploadId: "1"), .init(), nil) }
        await #expect(throws: refused) {
            try await s3.uploadPartCopy(bucket: "films", key: "a", .init(partNumber: 1, uploadId: "1"), .init(copySource: "/films/b"))
        }
    }

    @Test
    func `the location of a bucket in the first region has no name`() async throws {
        let s3 = Amazon.S3.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            HTTP.Router.Response(status: .ok, content: bytes("<LocationConstraint xmlns=\"http://s3.amazonaws.com/doc/2006-03-01/\"/>"))
        })

        #expect(try await s3.getBucketLocation(bucket: "films", .init()).description.isEmpty)
    }

    @Test
    func `an object that is itself such a document is read as any other`() async throws {
        let document = "<Error><Code>InternalError</Code></Error>"
        let s3 = Amazon.S3.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            HTTP.Router.Response(status: .ok, content: bytes(document))
        })

        #expect(text(try await s3.getObject(bucket: "logs", key: "a.xml", .init(), .init()).body) == document)
    }
}
