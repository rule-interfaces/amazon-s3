public import Amazon_S3
import Coder
import Either
public import HTTP
public import HTTP_Router
import IETF_RFC_3339
import IETF_RFC_9110

extension Amazon.S3 {
    public actor Holding {
        public private(set) var buckets: [String: [String: [Byte]]]
        private var described: [String: [String: Description]] = [:]
        private var uploads: [String: Upload] = [:]
        private var started: Int = 0

        public init(_ buckets: [String: [String: [Byte]]]) {
            self.buckets = buckets
        }
    }
}

extension Amazon.S3.Holding {
    static func absent(_ code: String, _ message: String) -> Amazon.S3.Failure {
        .refused(.notFound, reason: .init(code: code, message: message))
    }

    static var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime> { .init(text: "1970-01-01T00:00:00Z") }

    static func tag(_ bytes: [Byte]) -> String {
        "\"" + Amazon.Signature.digest(bytes.map(\.bitPattern)).prefix(32) + "\""
    }

    public func describe(_ key: String, in bucket: String, type: String?, metadata: [String: String] = [:]) {
        described[bucket, default: [:]][key] = Description(type: type, metadata: metadata)
    }

    func objects(of bucket: String) throws(Amazon.S3.Failure) -> [String: [Byte]] {
        guard let objects = buckets[bucket] else { throw Self.absent("NoSuchBucket", "The specified bucket does not exist") }
        return objects
    }

    func bytes(of key: String, in bucket: String) throws(Amazon.S3.Failure) -> [Byte] {
        guard let bytes = try objects(of: bucket)[key] else { throw Self.absent("NoSuchKey", "The specified key does not exist.") }
        return bytes
    }
}

extension Amazon.S3.Holding {
    func create(_ bucket: String) throws(Amazon.S3.Failure) -> Amazon.S3.API.CreateBucket.Output {
        guard buckets[bucket] == nil else {
            throw .refused(.conflict, reason: .init(code: "BucketAlreadyOwnedByYou", message: "The bucket exists and is yours."))
        }
        buckets[bucket] = [:]
        return .init(status: .ok, headers: .init(location: "/\(bucket)"))
    }

    func put(_ input: Amazon.S3.API.PutObject.Input) throws(Amazon.S3.Failure) -> Amazon.S3.API.PutObject.Output {
        _ = try objects(of: input.bucket)
        let bytes = input.request.bytes
        buckets[input.bucket]?[input.key] = bytes
        described[input.bucket, default: [:]][input.key] = Description(type: "\(input.request.contentType)", metadata: input.headers.metadata)
        return .init(status: .ok, headers: .init(eTag: Self.tag(bytes)))
    }

    func copy(_ input: Amazon.S3.API.CopyObject.Input) throws(Amazon.S3.Failure) -> Amazon.S3.API.CopyObject.Output {
        guard let source = Amazon.S3.Source(input.headers.copySource) else {
            throw .refused(.badRequest, reason: .init(code: "InvalidArgument", message: "The copy source is not a bucket and a key."))
        }
        let bytes = try bytes(of: source.key, in: source.bucket)
        _ = try objects(of: input.bucket)
        buckets[input.bucket]?[input.key] = bytes
        described[input.bucket, default: [:]][input.key] = described[source.bucket]?[source.key]
        return .init(status: .ok, headers: .init(), body: .init(eTag: Self.tag(bytes), lastModified: Self.modified))
    }

    func get(_ input: Amazon.S3.API.GetObject.Input) throws(Amazon.S3.Failure) -> Amazon.S3.API.GetObject.Output {
        let whole = try bytes(of: input.key, in: input.bucket)
        let description = description(of: input.key, in: input.bucket)
        var headers = Amazon.S3.API.Reply.GetObjectHeaders(eTag: Self.tag(whole), contentType: description.type, metadata: description.metadata)
        guard let range = input.headers.range.flatMap(Amazon.S3.Range.init) else {
            headers.contentLength = Int64(whole.count)
            return .init(status: .ok, headers: headers, body: whole)
        }
        let offset = Int(clamping: Cardinal(range.offset))
        guard offset < whole.count else {
            throw .refused(.rangeNotSatisfiable, reason: .init(code: "InvalidRange", message: "The requested range is not satisfiable"))
        }
        let slice = Array(whole[offset...].prefix(Int(clamping: range.count)))
        headers.contentLength = Int64(slice.count)
        headers.contentRange = "bytes \(offset)-\(offset + slice.count - 1)/\(whole.count)"
        return .init(status: .partialContent, headers: headers, body: slice)
    }

    func head(_ input: Amazon.S3.API.HeadObject.Input) throws(Amazon.S3.Failure) -> Amazon.S3.API.HeadObject.Output {
        guard let whole = buckets[input.bucket]?[input.key] else { throw .refused(.notFound, reason: nil) }
        let description = description(of: input.key, in: input.bucket)
        return .init(
            status: .ok,
            headers: .init(
                contentLength: Int64(whole.count),
                eTag: Self.tag(whole),
                contentType: description.type,
                metadata: description.metadata
            )
        )
    }

    private func description(of key: String, in bucket: String) -> Description {
        described[bucket]?[key] ?? Description(type: "binary/octet-stream", metadata: [:])
    }

    func delete(_ input: Amazon.S3.API.DeleteObject.Input) throws(Amazon.S3.Failure) -> Amazon.S3.API.DeleteObject.Output {
        _ = try objects(of: input.bucket)
        buckets[input.bucket]?[input.key] = nil
        described[input.bucket]?[input.key] = nil
        return .init(status: .noContent, headers: .init())
    }

    func list(_ input: Amazon.S3.API.ListObjectsV2.Input) throws(Amazon.S3.Failure) -> Amazon.S3.API.ListObjectsV2.Output {
        let objects = try objects(of: input.bucket)
        let query = input.query
        let prefix = query.prefix ?? ""
        let limit = Int(query.maxKeys ?? 1_000)
        var page = Amazon.S3.ListObjectsV2Output(isTruncated: false, contents: [], prefix: query.prefix, delimiter: query.delimiter, commonPrefixes: [])
        var last: String?
        for (key, bytes) in objects.sorted(by: { $0.key.utf8.lexicographicallyPrecedes($1.key.utf8) }) where key.utf8.starts(with: prefix.utf8) {
            var group: String?
            if let delimiter = query.delimiter, !delimiter.isEmpty {
                let rest = String(decoding: key.utf8.dropFirst(prefix.utf8.count), as: UTF8.self)
                if let found = rest.firstRange(of: delimiter) { group = prefix + rest[..<found.upperBound] }
            }
            let mark = group ?? key
            if let after = query.continuationToken, !after.utf8.lexicographicallyPrecedes(mark.utf8) { continue }
            if let group, group == page.commonPrefixes?.last?.prefix { continue }
            if (page.contents?.count ?? 0) + (page.commonPrefixes?.count ?? 0) == limit {
                page.isTruncated = true
                page.nextContinuationToken = last
                break
            }
            if let group {
                page.commonPrefixes?.append(.init(prefix: group))
            } else {
                page.contents?.append(.init(key: key, lastModified: Self.modified, eTag: Self.tag(bytes), size: Int64(bytes.count)))
            }
            last = mark
        }
        page.keyCount = Int32((page.contents?.count ?? 0) + (page.commonPrefixes?.count ?? 0))
        return .init(status: .ok, headers: .init(), body: page)
    }
}

extension Amazon.S3.Holding {
    private static var unknown: Amazon.S3.Failure { absent("NoSuchUpload", "The specified upload does not exist.") }

    private func held(_ id: String, of key: String, in bucket: String) throws(Amazon.S3.Failure) -> Upload {
        guard let upload = uploads[id], upload.bucket == bucket, upload.key == key else { throw Self.unknown }
        return upload
    }

    func start(_ input: Amazon.S3.API.CreateMultipartUpload.Input) throws(Amazon.S3.Failure) -> Amazon.S3.API.CreateMultipartUpload.Output {
        _ = try objects(of: input.bucket)
        started += 1
        let id = "upload-\(started)"
        uploads[id] = Upload(bucket: input.bucket, key: input.key)
        return .init(status: .ok, headers: .init(), body: .init(bucket: input.bucket, key: input.key, uploadId: id))
    }

    func send(_ input: Amazon.S3.API.UploadPart.Input) throws(Amazon.S3.Failure) -> Amazon.S3.API.UploadPart.Output {
        let id = input.query.uploadId
        _ = try held(id, of: input.key, in: input.bucket)
        let tag = "\"\(id)-\(input.query.partNumber)\""
        uploads[id]?.parts[tag] = input.request
        return .init(status: .ok, headers: .init(eTag: tag))
    }

    func finish(_ input: Amazon.S3.API.CompleteMultipartUpload.Input) throws(Amazon.S3.Failure) -> Amazon.S3.API.CompleteMultipartUpload.Output {
        let upload = try held(input.query.uploadId, of: input.key, in: input.bucket)
        var bytes: [Byte] = []
        for part in input.request?.parts ?? [] {
            guard let tag = part.eTag, let sent = upload.parts[tag] else {
                throw .refused(.badRequest, reason: .init(code: "InvalidPart", message: "One or more of the specified parts could not be found."))
            }
            bytes += sent
        }
        uploads[input.query.uploadId] = nil
        buckets[input.bucket]?[input.key] = bytes
        described[input.bucket]?[input.key] = nil
        return .init(status: .ok, headers: .init(), body: .init(bucket: input.bucket, key: input.key, eTag: Self.tag(bytes)))
    }

    func abandon(_ input: Amazon.S3.API.AbortMultipartUpload.Input) throws(Amazon.S3.Failure) -> Amazon.S3.API.AbortMultipartUpload.Output {
        _ = try held(input.query.uploadId, of: input.key, in: input.bucket)
        uploads[input.query.uploadId] = nil
        return .init(status: .noContent, headers: .init())
    }
}

extension Amazon.S3.Holding {
    public func answer(_ request: HTTP.Router.Request) -> HTTP.Router.Response {
        var asked = request
        do throws(HTTP.Router.Error) {
            return try answer(to: try Amazon.S3.API.router.parse(&asked))
        } catch {
            return HTTP.Router.Response(status: .badRequest)
        }
    }

    private func answer(to call: Amazon.S3.API.Call) throws(HTTP.Router.Error) -> HTTP.Router.Response {
        switch call {
        case .createBucket(let input): try reply(Amazon.S3.API.CreateBucket.self) { () throws(Amazon.S3.Failure) in try create(input.consume().bucket) }
        case .putObject(let input): try reply(Amazon.S3.API.PutObject.self) { () throws(Amazon.S3.Failure) in try put(input.consume()) }
        case .copyObject(let input): try reply(Amazon.S3.API.CopyObject.self) { () throws(Amazon.S3.Failure) in try copy(input.consume()) }
        case .getObject(let input): try reply(Amazon.S3.API.GetObject.self) { () throws(Amazon.S3.Failure) in try get(input.consume()) }
        case .headObject(let input): try reply(Amazon.S3.API.HeadObject.self) { () throws(Amazon.S3.Failure) in try head(input.consume()) }
        case .deleteObject(let input): try reply(Amazon.S3.API.DeleteObject.self) { () throws(Amazon.S3.Failure) in try delete(input.consume()) }
        case .listObjectsV2(let input): try reply(Amazon.S3.API.ListObjectsV2.self) { () throws(Amazon.S3.Failure) in try list(input.consume()) }
        case .createMultipartUpload(let input): try reply(Amazon.S3.API.CreateMultipartUpload.self) { () throws(Amazon.S3.Failure) in try start(input.consume()) }
        case .uploadPart(let input): try reply(Amazon.S3.API.UploadPart.self) { () throws(Amazon.S3.Failure) in try send(input.consume()) }
        case .completeMultipartUpload(let input): try reply(Amazon.S3.API.CompleteMultipartUpload.self) { () throws(Amazon.S3.Failure) in try finish(input.consume()) }
        case .abortMultipartUpload(let input): try reply(Amazon.S3.API.AbortMultipartUpload.self) { () throws(Amazon.S3.Failure) in try abandon(input.consume()) }

        default:
            try reply(Amazon.S3.API.GetObject.self) { () throws(Amazon.S3.Failure) in
                throw .refused(.notImplemented, reason: .init(code: "NotImplemented", message: "The test double does not answer this call."))
            }
        }
    }

    private func reply<Operation: HTTP.Operation>(
        _: Operation.Type,
        _ body: () throws(Amazon.S3.Failure) -> Operation.Output
    ) throws(HTTP.Router.Error) -> HTTP.Router.Response where Operation.Failure == Amazon.S3.Failure {
        let answer: Either<Amazon.S3.Failure, Operation.Output>
        do throws(Amazon.S3.Failure) {
            answer = .right(try body())
        } catch {
            answer = .left(error)
        }
        var response = HTTP.Router.Response(status: .ok)
        try Operation.reply.serialize(answer, into: &response)
        return response
    }
}
