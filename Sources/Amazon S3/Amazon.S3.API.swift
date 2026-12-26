extension Amazon.S3.API {
    public func slice(bucket: String, key: String, range: Amazon.S3.Range) async throws(Amazon.S3.Failure) -> [Byte] {
        let reply = try await getObject(bucket: bucket, key: key, .init(), .init(range: range.description))
        guard reply.status == .partialContent else { throw .unreadable }
        return reply.body
    }
}
