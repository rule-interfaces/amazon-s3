#if HTTPClient
    import Amazon_S3
    import Amazon_S3_HTTP_Client
    import Amazon_Signature
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import IETF_RFC_1123
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Amazon.S3 Wire Tests` {}

    extension `Amazon.S3 Wire Tests` {
        struct Seen: Equatable {
            var method: String
            var address: String
            var range: String?
            var signed: Bool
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

            func api(_ style: Amazon.S3.Address.Style = .bucket) throws(IETF.RFC.`1123`.Domain.Error) -> Amazon.S3.API {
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
                        of: Amazon.S3.Address(host: try .init("store.example"), style: style),
                        credential: .init(id: "key", secret: "secret"),
                        now: { 1_369_353_600 },
                        over: transport
                    )
                )
            }
        }
    }

    extension `Amazon.S3 Wire Tests` {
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
                Answer(status: 403, body: Array("<Error>no</Error>".utf8)),
                Answer(status: 301, body: Array("<Error><Code>PermanentRedirect</Code></Error>".utf8)),
                Answer(status: 304),
            ])
            let s3 = try script.api()
            let headers = try await s3.headObject(bucket: "films", key: "films/a b.mp4", .init(), .init()).headers
            #expect(
                headers
                    == .init(
                        lastModified: "Mon, 12 Oct 2009 17:50:00 GMT",
                        contentLength: 150_000_000,
                        eTag: "\"9b2cf535f27731c974343645a3985328\"",
                        contentType: "video/mp4",
                        metadata: ["take": "4"]
                    )
            )
            for refused in [
                Amazon.S3.Failure.refused(.init(404), reason: nil), .refused(.init(403), reason: nil),
                .refused(.init(301), reason: .init(code: "PermanentRedirect")), .refused(.init(304), reason: nil),
            ] {
                await #expect(throws: refused) { try await s3.headObject(bucket: "films", key: "a", .init(), .init()) }
            }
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
            let cut = "<ListBucketResult><IsTruncated>true</IsTruncated></ListBucketResult>"
            let script = Script([body, "<Other/>", cut].map { Answer(status: 200, body: Array($0.utf8)) })
            let s3 = try script.api()
            let page = try await s3.listObjectsV2(bucket: "films", .init(delimiter: "/", maxKeys: 2, prefix: "a & "), .init()).body
            #expect(
                page.contents == [
                    .init(
                        key: "a & <b>\r.txt",
                        lastModified: .init(text: "2009-10-12T17:50:00.000Z"),
                        eTag: "\"fba9dede5f27731c9771645a39863328\"",
                        size: 434_234,
                        storageClass: .standard
                    )
                ]
            )
            #expect(page.contents?.first?.lastModified?.value != nil)
            #expect(page.commonPrefixes == [.init(prefix: "a & c/")])
            #expect(try page.next() == "1ueGcxLPRx1Tr/XYExHnhbYLgveDs2J/wm36Hy4vbOwM=")
            await #expect(throws: Amazon.S3.Failure.unreadable) { try await s3.listObjectsV2(bucket: "films", .init(), .init()) }
            let last = try await s3.listObjectsV2(bucket: "films", .init(), .init()).body
            #expect(throws: Amazon.S3.Failure.unreadable) { try last.next() }
            #expect(
                script.seen.withLock { $0.first }
                    == Seen(method: "GET", address: "https://films.store.example/?list-type=2&delimiter=%2F&max-keys=2&prefix=a%20%26%20", range: nil, signed: true)
            )
        }

        @Test(.timeLimit(.minutes(1)))
        func `a range is the body of a 206, and any other success is unreadable`() async throws {
            let script = Script([Answer(status: 206, body: [1, 2, 3]), Answer(status: 200, body: [1, 2, 3])])
            let s3 = try script.api()
            let range = try #require(Amazon.S3.Range(offset: 5, count: 3))
            #expect(try await s3.slice(bucket: "films", key: "k", range: range).map(\.bitPattern) == [1, 2, 3])
            await #expect(throws: Amazon.S3.Failure.unreadable) { try await s3.slice(bucket: "films", key: "k", range: range) }
            #expect(script.seen.withLock { $0.first } == Seen(method: "GET", address: "https://films.store.example/k?x-id=GetObject", range: "bytes=5-7", signed: true))
        }

        @Test(.timeLimit(.minutes(1)))
        func `a removal and a creation succeed on a success, and a 404, a 409 and a lost send are failures`() async throws {
            let script = Script([Answer(status: 204), Answer(status: 404), Answer(status: 200), Answer(status: 409), Answer(status: 500)])
            let s3 = try script.api()
            let delete = { () async throws(Amazon.S3.Failure) in _ = try await s3.deleteObject(bucket: "films", key: "k", .init(), .init()) }
            let create = { () async throws(Amazon.S3.Failure) in _ = try await s3.createBucket(bucket: "films", .init(), nil) }
            try await delete()
            await #expect(throws: Amazon.S3.Failure.refused(.init(404), reason: nil)) { try await delete() }
            try await create()
            await #expect(throws: Amazon.S3.Failure.refused(.init(409), reason: nil)) { try await create() }
            await #expect(throws: Amazon.S3.Failure.refused(.init(500), reason: nil)) { try await delete() }
            await #expect(throws: Amazon.S3.Failure.unreachable) { try await delete() }
            #expect(script.seen.withLock { $0.map(\.method) } == ["DELETE", "DELETE", "PUT", "PUT", "DELETE", "DELETE"])
            #expect(script.seen.withLock { $0[2].address } == "https://films.store.example/")
        }

        @Test(.timeLimit(.minutes(1)))
        func `an object is written whole and read back whole, and an absent object is refused as not found`() async throws {
            let script = Script([Answer(status: 200), Answer(status: 200, body: [7, 8]), Answer(status: 404), Answer(status: 403)])
            let s3 = try script.api()
            _ = try await s3.putObject(bucket: "films", key: "films/k/0", .init(), .init([7, 8].map { Byte($0) }))
            #expect(try await s3.getObject(bucket: "films", key: "films/k/0", .init(), .init()).body.map(\.bitPattern) == [7, 8])
            await #expect(throws: Amazon.S3.Failure.refused(.init(404), reason: nil)) { try await s3.getObject(bucket: "films", key: "films/k/1", .init(), .init()) }
            await #expect(throws: Amazon.S3.Failure.refused(.init(403), reason: nil)) { try await s3.putObject(bucket: "films", key: "k", .init(), .init([])) }
            #expect(
                script.seen.withLock { $0.first }
                    == Seen(method: "PUT", address: "https://films.store.example/films/k/0?x-id=PutObject", range: nil, signed: true)
            )
        }

        @Test(.timeLimit(.minutes(1)))
        func `an upload in parts gives each part's tag, and a finish that answers 200 with an error is refused`() async throws {
            let started = "<InitiateMultipartUploadResult><Key>films/k</Key><UploadId>2~abc</UploadId></InitiateMultipartUploadResult>"
            let finished = "<CompleteMultipartUploadResult><Key>films/k</Key></CompleteMultipartUploadResult>"
            let script = Script([
                Answer(status: 200, body: Array(started.utf8)),
                Answer(status: 200, fields: ["ETag": "\"tag\""]),
                Answer(status: 200),
                Answer(status: 200, body: Array(finished.utf8)),
                Answer(status: 200, body: Array("<Error><Code>InternalError</Code></Error>".utf8)),
                Answer(status: 204),
                Answer(status: 200),
                Answer(status: 200, body: Array(started.replacing("2~abc", with: "").utf8)),
            ])
            let s3 = try script.api()
            let upload = try await Amazon.S3.Upload.start("films/k", in: "films", over: s3)
            #expect(upload == Amazon.S3.Upload(bucket: "films", key: "films/k", id: "2~abc"))
            #expect(try await upload.send([Byte(7)], part: 1, over: s3) == "\"tag\"")
            await #expect(throws: Amazon.S3.Failure.unreadable) { try await upload.send([Byte(7)], part: 2, over: s3) }
            try await upload.finish(tags: ["\"tag\""], over: s3)
            await #expect(throws: Amazon.S3.Failure.refused(.init(200), reason: .init(code: "InternalError"))) {
                try await upload.finish(tags: ["\"tag\""], over: s3)
            }
            try await upload.abandon(over: s3)
            await #expect(throws: Amazon.S3.Failure.unreadable) { try await Amazon.S3.Upload.start("films/k", in: "films", over: s3) }
            await #expect(throws: Amazon.S3.Failure.unreadable) { try await Amazon.S3.Upload.start("films/k", in: "films", over: s3) }
            #expect(script.seen.withLock { $0.map(\.method) } == ["POST", "PUT", "PUT", "POST", "POST", "DELETE", "POST", "POST"])
            #expect(script.seen.withLock { $0[1].address } == "https://films.store.example/films/k?x-id=UploadPart&partNumber=1&uploadId=2~abc")
        }

        @Test(.timeLimit(.minutes(1)))
        func `the bucket stands in the path where the address says so, and where a host cannot hold its name`() async throws {
            let path = Script([Answer(status: 200)])
            _ = try await path.api(.path).getObject(bucket: "films", key: "a//b/", .init(), .init())
            #expect(path.seen.withLock { $0.first?.address } == "https://store.example/films/a//b/?x-id=GetObject")

            let script = Script([Answer(status: 200), Answer(status: 200), Answer(status: 200)])
            let s3 = try script.api()
            _ = try await s3.getObject(bucket: "my.films", key: "a", .init(), .init())
            _ = try await s3.getObject(bucket: "films", key: "/a//b/", .init(), .init())
            await #expect(throws: Amazon.S3.Failure.unreachable) { try await s3.getObject(bucket: "films/other", key: "a", .init(), .init()) }
            await #expect(throws: Amazon.S3.Failure.unreadable) { try await s3.listBuckets(.init()) }
            #expect(
                script.seen.withLock { $0.map(\.address) } == [
                    "https://store.example/my.films/a?x-id=GetObject", "https://films.store.example//a//b/?x-id=GetObject",
                    "https://store.example/?x-id=ListBuckets",
                ]
            )
        }
    }
#endif
