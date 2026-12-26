extension Amazon.S3 {
    @frozen public struct Upload: Hashable, Sendable {
        public let bucket: String
        public let key: String
        public let id: String

        public init(bucket: String, key: String, id: String) {
            self.bucket = bucket
            self.key = key
            self.id = id
        }
    }
}

extension Amazon.S3.Upload {
    public static let least = 5_242_880

    public static func start(_ key: String, in bucket: String, over s3: Amazon.S3.API) async throws(Amazon.S3.Failure) -> Self {
        let started = try await s3.createMultipartUpload(bucket: bucket, key: key, .init()).body
        guard let id = started.uploadId, !id.isEmpty else { throw .unreadable }
        return Self(bucket: bucket, key: key, id: id)
    }

    public func send(_ bytes: [Byte], part number: Int32, over s3: Amazon.S3.API) async throws(Amazon.S3.Failure) -> String {
        let sent = try await s3.uploadPart(bucket: bucket, key: key, .init(partNumber: number, uploadId: id), .init(), bytes)
        guard let tag = sent.headers.eTag, !tag.isEmpty else { throw .unreadable }
        return tag
    }

    public func finish(tags: [String], over s3: Amazon.S3.API) async throws(Amazon.S3.Failure) {
        let parts = tags.enumerated().map { Amazon.S3.CompletedPart(eTag: $0.element, partNumber: Int32($0.offset + 1)) }
        _ = try await s3.completeMultipartUpload(bucket: bucket, key: key, .init(uploadId: id), .init(), .init(parts: parts))
    }

    public func abandon(over s3: Amazon.S3.API) async throws(Amazon.S3.Failure) {
        _ = try await s3.abortMultipartUpload(bucket: bucket, key: key, .init(uploadId: id), .init())
    }
}
