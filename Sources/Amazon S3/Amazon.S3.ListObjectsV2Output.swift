extension Amazon.S3.ListObjectsV2Output {
    public func next() throws(Amazon.S3.Failure) -> String? {
        guard isTruncated == true else { return nil }
        guard let nextContinuationToken else { throw .unreadable }
        return nextContinuationToken
    }
}
