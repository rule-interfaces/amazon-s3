import Amazon_S3
import Amazon_S3_Test_Support
import Testing

@Suite struct `Amazon.S3.API.Laws Tests` {}

extension `Amazon.S3.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let request = Amazon.S3.API.Request.HeadObjectQuery(versionId: "3")
        let call: Amazon.S3.API.Call = .headObject(bucket: "films", key: "a", request, .init())
        let held = Amazon.S3.Holding(["films": ["a": [Byte(1)]]])
        let s3 = Amazon.S3.API(sending: { await held.answer($0) })

        #expect(try Amazon.S3.API.Laws.reads(call))
        #expect(try await s3.headObject(bucket: "films", key: "a", request, .init()).headers.contentLength == 1)
        #expect(try await Amazon.S3.Path(s3).object("films", "a").getObject(.init(), .init()) == [Byte(1)])
        #expect(try await Amazon.S3.Path(s3).bucket("films").listObjectsV2(.init(), .init()).keyCount == 1)
    }
}
