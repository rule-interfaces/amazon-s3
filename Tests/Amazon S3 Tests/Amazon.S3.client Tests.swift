#if HTTPClient
    import Amazon_S3
    import Amazon_S3_HTTP_Client
    import Amazon_S3_Test_Support
    import Amazon_Signature
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_1123
    import IETF_RFC_8259
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Amazon.S3.client Tests` {}

    extension `Amazon.S3.client Tests` {
        final class Record: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])

            func api(_ held: Amazon.S3.Holding? = nil, at address: Amazon.S3.Address, token: String? = nil) -> Amazon.S3.API {
                let network = HTTP.Client.answered { [self] request in
                    asked.withLock { $0.append(request) }
                    return await held?.answer(request) ?? HTTP.Router.Response(status: .serviceUnavailable)
                }
                let credential = Amazon.Signature.Credential(id: "AKIAIOSFODNN7EXAMPLE", secret: "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY", token: token)
                return Amazon.S3.API(over: Amazon.S3.client(of: address, credential: credential, now: { 1_369_353_600 }, over: network))
            }

            static let refused = Amazon.S3.Failure.refused(.serviceUnavailable, reason: nil)

            var last: HTTP.Router.Request? { asked.withLock { $0.last } }
        }

        static func header(_ name: String, of request: HTTP.Router.Request) -> String? {
            request.headers[.init(unchecked: name)].first?.text
        }

        @Test(.timeLimit(.minutes(1)))
        func `the client writes, reads, sizes, lists and removes an object over the double, with the bucket in the path`() async throws {
            let held = Amazon.S3.Holding(["taken": [:]])
            let record = Record()
            let s3 = record.api(held, at: .init(host: try .init("s3.amazonaws.com"), style: .path))

            _ = try await s3.createBucket(bucket: "examplebucket", .init(), nil)
            _ = try await s3.putObject(bucket: "examplebucket", key: "films/a film.txt", .init(), .init(bytes("Welcome to Amazon S3.")))
            #expect(text(try await s3.getObject(bucket: "examplebucket", key: "films/a film.txt", .init(), .init()).body) == "Welcome to Amazon S3.")
            let name = try #require(Amazon.S3.Range(offset: 11, count: 6))
            #expect(text(try await s3.slice(bucket: "examplebucket", key: "films/a film.txt", range: name)) == "Amazon")
            #expect(try await s3.headObject(bucket: "examplebucket", key: "films/a film.txt", .init(), .init()).headers.contentLength == 21)
            #expect(try await s3.listObjectsV2(bucket: "examplebucket", .init(), .init()).body.contents?.map(\.key) == ["films/a film.txt"])
            _ = try await s3.deleteObject(bucket: "examplebucket", key: "films/a film.txt", .init(), .init())
            #expect(await held.buckets == ["taken": [:], "examplebucket": [:]])

            let key = "https://s3.amazonaws.com/examplebucket/films/a%20film.txt?x-id="
            #expect(
                record.asked.withLock { $0.map { $0.target.reference ?? "" } } == [
                    "https://s3.amazonaws.com/examplebucket", key + "PutObject", key + "GetObject", key + "GetObject",
                    "https://s3.amazonaws.com/examplebucket/films/a%20film.txt", "https://s3.amazonaws.com/examplebucket?list-type=2",
                    key + "DeleteObject",
                ]
            )
        }

        @Test(.timeLimit(.minutes(1)))
        func `a call to a bucket is signed for its own host, with Amazon's published signature`() async throws {
            let record = Record()
            let s3 = record.api(at: .init(host: try .init("s3.amazonaws.com")))

            await #expect(throws: Record.refused) { try await s3.getBucketLifecycleConfiguration(bucket: "examplebucket", .init()) }
            let request = try #require(record.last)

            #expect(request.target.reference == "https://examplebucket.s3.amazonaws.com/?lifecycle=")
            #expect(Self.header("x-amz-date", of: request) == "20130524T000000Z")
            #expect(Self.header("x-amz-content-sha256", of: request) == Amazon.Signature.empty)
            #expect(
                Self.header("authorization", of: request)
                    == "AWS4-HMAC-SHA256 Credential=AKIAIOSFODNN7EXAMPLE/20130524/us-east-1/s3/aws4_request, "
                    + "SignedHeaders=host;x-amz-content-sha256;x-amz-date, "
                    + "Signature=fea454ca298b7da1c68078a5d1bdbfbbe0d65c699e0f91ac7a200a0136783543"
            )
        }

        @Test(.timeLimit(.minutes(1)))
        func `a write is signed over the digest of its bytes, and sends its session's token`() async throws {
            let record = Record()
            let s3 = record.api(at: .init(host: try .init("s3.amazonaws.com")), token: "session")

            await #expect(throws: Record.refused) {
                try await s3.putObject(
                    bucket: "examplebucket",
                    key: "test$file.text",
                    .init(storageClass: .reducedRedundancy),
                    .init(bytes("Welcome to Amazon S3."))
                )
            }
            let request = try #require(record.last)

            #expect(request.method == .put)
            #expect(request.target.reference == "https://examplebucket.s3.amazonaws.com/test%24file.text?x-id=PutObject")
            #expect(Self.header("x-amz-content-sha256", of: request) == "44ce7dd67c959e0d3524ffac1771dfbba87d2b6b4b4e99e42034a8b803f8b072")
            #expect(Self.header("x-amz-storage-class", of: request) == "REDUCED_REDUNDANCY")
            #expect(Self.header("x-amz-security-token", of: request) == "session")
            #expect(Self.header("content-type", of: request) == "application/octet-stream")
            #expect(text(request.content) == "Welcome to Amazon S3.")
        }

        @Test(.timeLimit(.minutes(1)))
        func `a reply of S3 Object Lambda goes to the host of its route, signed for that service`() async throws {
            let record = Record()
            let s3 = record.api(at: try .init(region: "eu-west-1"))

            await #expect(throws: Record.refused) { try await s3.objectLambda.writeGetObjectResponse(.init(requestRoute: "io-cell1", requestToken: "token"), bytes("hello")) }
            let request = try #require(record.last)

            #expect(request.target.reference == "https://io-cell1.s3-object-lambda.eu-west-1.amazonaws.com/WriteGetObjectResponse")
            #expect(Self.header("authorization", of: request)?.contains("/20130524/eu-west-1/s3-object-lambda/aws4_request") == true)
            await #expect(throws: Amazon.S3.Failure.unreadable) {
                try await s3.objectLambda.writeGetObjectResponse(.init(requestRoute: "evil.example/", requestToken: "token"), bytes("hello"))
            }
            #expect(record.asked.withLock(\.count) == 1)
        }
    }

    extension `Amazon.S3.client Tests` {
        @Test(.timeLimit(.minutes(1)))
        func `a call that Amazon refuses without a checksum gets one, unless it has its own`() async throws {
            let record = Record()
            let s3 = record.api(at: .init(host: try .init("s3.amazonaws.com")))
            let removed = Amazon.S3.API.Request.DeleteObjects(objects: [.init(key: "a")])

            await #expect(throws: Record.refused) { try await s3.deleteObjects(bucket: "films", .init(), removed) }
            let summed = try #require(record.last)
            #expect(Self.header("x-amz-checksum-sha256", of: summed)?.count == 44)
            #expect(Self.header("authorization", of: summed)?.contains(";x-amz-checksum-sha256;") == true)

            await #expect(throws: Record.refused) { try await s3.putBucketPolicy(bucket: "films", .init(contentMd5: "own"), "{}") }
            #expect(Self.header("x-amz-checksum-sha256", of: try #require(record.last)) == nil)
            await #expect(throws: Record.refused) { try await s3.putObject(bucket: "films", key: "a", .init(), .init(bytes("1"))) }
            #expect(Self.header("x-amz-checksum-sha256", of: try #require(record.last)) == nil)
        }

        @Test(.timeLimit(.minutes(1)))
        func `the calls that get a checksum are those the model names`() async throws {
            let model = try Model.whole.get()
            // SAFETY: a Mutex, not an actor: it guards one short write and one read of this text, none across an await; no atomic holds a string.
            let sent = Mutex<HTTP.Router.Request?>(nil)
            let network = HTTP.Client.answered { request in
                sent.withLock { $0 = request }
                return HTTP.Router.Response(status: .ok)
            }
            let client = Amazon.S3.client(
                of: .init(host: try .init("s3.amazonaws.com")),
                credential: .init(id: "id", secret: "secret"),
                now: { 1_369_353_600 },
                over: network
            )
            var required = 0
            for (name, shape) in model.operations() where shape["traits"]?["smithy.api#http"]?["method"]?.string != "GET" {
                let http = Model.trait("http", of: shape)
                let path = (http?["uri"]?.string ?? "").replacing("{Bucket}", with: "films").replacing("{Key+}", with: "a")
                let isRequired = shape["traits"]?["aws.protocols#httpChecksum"]?["requestChecksumRequired"]?.bool == true
                let request = HTTP.Router.Request(
                    method: try #require(HTTP.Method(http?["method"]?.string ?? "")),
                    target: try HTTP.Target(path),
                    headers: [],
                    content: bytes("<a/>")
                )
                _ = try await client.send(request)
                let summed = try #require(sent.withLock { $0 })
                #expect((Self.header("x-amz-checksum-sha256", of: summed) != nil) == isRequired, "\(name)")
                if isRequired { required += 1 }
            }
            #expect(required == 26)
        }
    }
#endif
