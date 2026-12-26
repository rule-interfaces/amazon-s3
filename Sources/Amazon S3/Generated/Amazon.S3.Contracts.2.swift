import Amazon_S3_Contracts_1
public import Amazon_S3_Types

extension Amazon.S3 {
    public struct Path: Sendable {
        package let contract: AmazonS3Contracts.API

        public init(_ api: AmazonS3Contracts.API) { contract = api }
    }
}

extension Amazon.S3.Path {
    public func listBuckets(
        maxBuckets: Int32? = nil,
        continuationToken: String? = nil,
        prefix: String? = nil,
        bucketRegion: String? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketsOutput {
        try await self.contract.listBuckets(AmazonS3Contracts1.Request.ListBucketsQuery(maxBuckets: maxBuckets, continuationToken: continuationToken, prefix: prefix, bucketRegion: bucketRegion))
    }

    public func listDirectoryBuckets(continuationToken: String? = nil, maxDirectoryBuckets: Int32? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.ListDirectoryBucketsOutput {
        try await self.contract.listDirectoryBuckets(AmazonS3Contracts1.Request.ListDirectoryBucketsQuery(continuationToken: continuationToken, maxDirectoryBuckets: maxDirectoryBuckets))
    }
}
