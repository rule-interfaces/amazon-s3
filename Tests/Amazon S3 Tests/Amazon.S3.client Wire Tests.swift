#if HTTPClient
    import Amazon_S3
    import Amazon_S3_HTTP_Client
    import Amazon_Signature
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import IETF_RFC_1123
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    extension Amazon.S3.Bucket.Test {
        @Suite
        struct Wire {}
    }

    extension Amazon.S3.Bucket.Test.Wire {
        struct Seen: Equatable {
            var method: String
            var address: String
            var range: String?
            var signed: Bool
        }

        actor Address {
            var sent = ""
            func record(_ address: String) { sent = address }
        }

        struct Answer: Sendable {
            var status: Int
            var fields: [String: String] = [:]
            var body: [UInt8] = []
        }

        final class Script: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let seen = Mutex<[Seen]>([])
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let answers: Mutex<[Answer]>

            init(_ answers: [Answer]) {
                self.answers = Mutex(answers)
            }

            func api() throws(IETF.RFC.`1123`.Domain.Error) -> Amazon.S3.API {
                let transport = HTTP.Client { [self] request throws(HTTP.Client.Error) in
                    let header = { (name: String) in request.headers.first { $0.name.description.lowercased() == name }?.value.description }
                    let authorization = header("authorization") ?? ""
                    seen.withLock {
                        $0.append(
                            Seen(
                                method: "\(request.method)",
                                address: request.target.reference ?? "",
                                range: header("range"),
                                signed: authorization.hasPrefix("AWS4-HMAC-SHA256 Credential=key/20130524/us-east-1/s3/aws4_request")
                            )
                        )
                    }
                    guard let answer = answers.withLock({ $0.isEmpty ? nil : $0.removeFirst() }) else { throw .unreachable }
                    let headers = IETF.RFC.`9110`.Message.Headers(
                        answer.fields.map { IETF.RFC.`9110`.Field(name: .init(unchecked: $0.key), value: .init(unchecked: $0.value)) }
                    )
                    return IETF.RFC.`9110`.Message.Response(status: .init(answer.status), headers: headers, content: answer.body.map { Byte($0) })
                }
                return Amazon.S3.API(
                    over: Amazon.S3.client(
                        bucket: Amazon.S3.Bucket(name: "films", host: try IETF.RFC.`1123`.Domain("store.example")),
                        credential: .init(id: "key", secret: "secret"),
                        now: { 1_369_353_600 },
                        over: transport
                    )
                )
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a signed request to an address without a path is sent to the root`() async throws {
            let address = Address()
            let transport = HTTP.Client { request throws(HTTP.Client.Error) in
                await address.record(request.target.reference ?? "")
                return IETF.RFC.`9110`.Message.Response(status: .init(200))
            }
            let client = transport.signed(by: .init(id: "key", secret: "secret"), region: "us-east-1", service: "s3", now: { 1_369_353_600 })
            _ = try await client.send(.init(method: .get, target: .resource(IETF.RFC.`3986`.URI(unchecked: "https://store.example"))))
            #expect(await address.sent == "https://store.example/")
        }

        @Test(.timeLimit(.minutes(1)))
        func `what is known of an object is read from its headers, and an absent object is refused as not found`() async throws {
            let script = Script([
                Answer(
                    status: 200,
                    fields: [
                        "Content-Length": "150000000",
                        "Content-Type": "video/mp4",
                        "ETag": "\"9b2cf535f27731c974343645a3985328\"",
                        "Last-Modified": "Mon, 12 Oct 2009 17:50:00 GMT",
                        "x-amz-meta-take": "4",
                    ]
                ),
                Answer(status: 404),
                Answer(status: 200),
                Answer(status: 403, body: Array("<Error>no</Error>".utf8)),
            ])
            let s3 = try script.api()
            #expect(
                try await s3.objects.metadata(of: "films/a b.mp4")
                    == .init(
                        size: 150_000_000,
                        type: "video/mp4",
                        tag: "\"9b2cf535f27731c974343645a3985328\"",
                        modified: .init(secondsSinceUnixEpoch: 1_255_369_800),
                        user: ["take": "4"]
                    )
            )
            await #expect(throws: Amazon.S3.Failure.refused(nil, .init(404))) { try await s3.objects.metadata(of: "films/none") }
            await #expect(throws: Amazon.S3.Failure.unreadable) { try await s3.objects.metadata(of: "films/odd") }
            await #expect(throws: Amazon.S3.Failure.refused(nil, .init(403))) { try await s3.objects.metadata(of: "films/shut") }
            #expect(
                script.seen.withLock { $0.first } == Seen(method: "HEAD", address: "https://films.store.example/films/a%20b.mp4", range: nil, signed: true)
            )
        }

        @Test(.timeLimit(.minutes(1)))
        func `a listing is read from Amazon's XML, entities and all, with the token of the next page`() async throws {
            let body = """
                <?xml version="1.0" encoding="UTF-8"?>
                <ListBucketResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
                    <Name>films</Name><Prefix>a &amp; </Prefix><KeyCount>2</KeyCount><MaxKeys>2</MaxKeys><Delimiter>/</Delimiter>
                    <IsTruncated>true</IsTruncated><NextContinuationToken>1ueGcxLPRx1Tr/XYExHnhbYLgveDs2J/wm36Hy4vbOwM=</NextContinuationToken>
                    <Contents><Key>a &amp; &lt;b&gt;&#13;.txt</Key><LastModified>2009-10-12T17:50:00.000Z</LastModified>
                        <ETag>&quot;fba9dede5f27731c9771645a39863328&quot;</ETag><Size>434234</Size><StorageClass>STANDARD</StorageClass></Contents>
                    <CommonPrefixes><Prefix>a &amp; c/</Prefix></CommonPrefixes>
                </ListBucketResult>
                """
            let script = Script([Answer(status: 200, body: Array(body.utf8)), Answer(status: 200, body: Array("<Other/>".utf8))])
            let s3 = try script.api()
            let page = try await s3.objects.list(.init(prefix: "a & ", delimiter: "/", limit: 2))
            #expect(
                page
                    == .init(
                        entries: [
                            .init(
                                key: "a & <b>\r.txt",
                                size: 434_234,
                                tag: "\"fba9dede5f27731c9771645a39863328\"",
                                modified: .init(secondsSinceUnixEpoch: 1_255_369_800)
                            )
                        ],
                        prefixes: ["a & c/"],
                        next: "1ueGcxLPRx1Tr/XYExHnhbYLgveDs2J/wm36Hy4vbOwM="
                    )
            )
            await #expect(throws: Amazon.S3.Failure.unreadable) { try await s3.objects.list(.init()) }
            #expect(
                script.seen.withLock { $0.first }
                    == Seen(method: "GET", address: "https://films.store.example/?list-type=2&prefix=a%20%26%20&delimiter=%2F&max-keys=2", range: nil, signed: true)
            )
        }

        @Test(.timeLimit(.minutes(1)))
        func `a temporary credential's token is sent and signed with every request`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let held = Mutex<[HTTP.Router.Request]>([])
            let transport = HTTP.Client { request throws(HTTP.Client.Error) in
                held.withLock { $0.append(request) }
                return IETF.RFC.`9110`.Message.Response(status: .init(200))
            }
            let client = transport.signed(by: .init(id: "key", secret: "secret", token: "to/ken+="), region: "us-east-1", service: "s3", now: { 1_369_353_600 })
            _ = try await client.send(.init(method: .get, target: .resource(IETF.RFC.`3986`.URI(unchecked: "https://store.example/k"))))

            let request = try #require(held.withLock { $0.first })
            #expect(request.headers[.init(unchecked: "x-amz-security-token")].first?.text == "to/ken+=")
            #expect(request.headers[.authorization].first?.text.contains("SignedHeaders=host;x-amz-content-sha256;x-amz-date;x-amz-security-token,") == true)
        }

        @Test(.timeLimit(.minutes(1)))
        func `a range is the body of a 206, and any other success is unreadable`() async throws {
            let script = Script([Answer(status: 206, body: [1, 2, 3]), Answer(status: 200, body: [1, 2, 3])])
            let s3 = try script.api()
            #expect(try await s3.objects.slice("k", range: .init(offset: 5, count: 3)).map(\.bitPattern) == [1, 2, 3])
            await #expect(throws: Amazon.S3.Failure.unreadable) { try await s3.objects.slice("k", range: .init(offset: 5, count: 3)) }
            #expect(script.seen.withLock { $0.first } == Seen(method: "GET", address: "https://films.store.example/k", range: "bytes=5-7", signed: true))
        }

        @Test(.timeLimit(.minutes(1)))
        func `a removal and a creation succeed on a success, and a 404, a 409 and a lost send are failures`() async throws {
            let script = Script([Answer(status: 204), Answer(status: 404), Answer(status: 200), Answer(status: 409), Answer(status: 500)])
            let s3 = try script.api()
            try await s3.objects.remove("k")
            await #expect(throws: Amazon.S3.Failure.refused(nil, .init(404))) { try await s3.objects.remove("k") }
            try await s3.buckets.create()
            await #expect(throws: Amazon.S3.Failure.refused(nil, .init(409))) { try await s3.buckets.create() }
            await #expect(throws: Amazon.S3.Failure.refused(nil, .init(500))) { try await s3.objects.remove("k") }
            await #expect(throws: Amazon.S3.Failure.unreachable) { try await s3.objects.remove("k") }
            #expect(script.seen.withLock { $0.map(\.method) } == ["DELETE", "DELETE", "PUT", "PUT", "DELETE", "DELETE"])
        }

        @Test(.timeLimit(.minutes(1)))
        func `an object is written whole and read back whole, and an absent object is refused as not found`() async throws {
            let script = Script([Answer(status: 200), Answer(status: 200, body: [7, 8]), Answer(status: 404), Answer(status: 403)])
            let s3 = try script.api()
            try await s3.objects.write([7, 8].map { Byte($0) }, to: "films/k/0")
            #expect(try await s3.objects.read("films/k/0").map(\.bitPattern) == [7, 8])
            await #expect(throws: Amazon.S3.Failure.refused(nil, .init(404))) { try await s3.objects.read("films/k/1") }
            await #expect(throws: Amazon.S3.Failure.refused(nil, .init(403))) { try await s3.objects.write([], to: "k") }
            #expect(
                script.seen.withLock { $0.first } == Seen(method: "PUT", address: "https://films.store.example/films/k/0", range: nil, signed: true)
            )
        }

        @Test(.timeLimit(.minutes(1)))
        func `an upload in parts gives each part's tag, and a finish that answers 200 with an error is refused`() async throws {
            let started = Array("<InitiateMultipartUploadResult><Key>films/k</Key><UploadId>2~abc</UploadId></InitiateMultipartUploadResult>".utf8)
            let failed = Array("<Error><Code>InternalError</Code></Error>".utf8)
            let script = Script([
                Answer(status: 200, body: started),
                Answer(status: 200, fields: ["ETag": "\"tag\""]),
                Answer(status: 200),
                Answer(status: 200),
                Answer(status: 200, body: failed),
                Answer(status: 204),
                Answer(status: 200),
            ])
            let s3 = try script.api()
            let upload = try await s3.uploads.start("films/k")
            #expect(upload == Amazon.S3.Upload(key: "films/k", id: "2~abc"))
            #expect(try await s3.uploads.send([7].map { Byte($0) }, to: upload, part: 1) == "\"tag\"")
            await #expect(throws: Amazon.S3.Failure.unreadable) { try await s3.uploads.send([7].map { Byte($0) }, to: upload, part: 2) }
            try await s3.uploads.finish(upload, tags: ["\"tag\""])
            await #expect(throws: Amazon.S3.Failure.refused(.init(code: "InternalError", message: ""), .init(200))) {
                try await s3.uploads.finish(upload, tags: ["\"tag\""])
            }
            try await s3.uploads.abandon(upload)
            await #expect(throws: Amazon.S3.Failure.unreadable) { try await s3.uploads.start("films/k") }
            #expect(script.seen.withLock { $0.map(\.method) } == ["POST", "PUT", "PUT", "POST", "POST", "DELETE", "POST"])
            #expect(script.seen.withLock { $0[1].address } == "https://films.store.example/films/k?uploadId=2~abc&partNumber=1")
        }
    }
#endif
