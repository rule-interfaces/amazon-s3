public import Amazon_S3_Contracts_1
public import Amazon_S3_Types
public import HTTP
public import HTTP_Router_Reply

extension Amazon.S3.Path {
    public struct Bucket: Sendable {
        package let contract: AmazonS3Contracts.API
        package let bucket: String
    }
}

extension Amazon.S3.Path {
    public func bucket(_ bucket: String) -> Amazon.S3.Path.Bucket { .init(contract: contract, bucket: bucket) }
}

extension Amazon.S3.Path.Bucket {
    public func getBucketMetadataConfiguration(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketMetadataConfigurationResult {
        try await self.contract.getBucketMetadataConfiguration(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketMetadataConfigurationHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func createBucketMetadataConfiguration(
        _ headers: AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders,
        _ request: AmazonS3Contracts1.Request.CreateBucketMetadataConfiguration
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.createBucketMetadataConfiguration(bucket: self.bucket, headers, request)
    }

    public func deleteBucketMetadataConfiguration(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketMetadataConfiguration(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketMetadataConfigurationHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketMetadataTableConfiguration(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketMetadataTableConfigurationResult {
        try await self.contract.getBucketMetadataTableConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.GetBucketMetadataTableConfigurationHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func createBucketMetadataTableConfiguration(
        _ headers: AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders,
        _ request: AmazonS3Contracts1.Request.CreateBucketMetadataTableConfiguration
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.createBucketMetadataTableConfiguration(bucket: self.bucket, headers, request)
    }

    public func deleteBucketMetadataTableConfiguration(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketMetadataTableConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.DeleteBucketMetadataTableConfigurationHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func createSession(
        sessionMode: AmazonS3Contracts1.Request.CreateSessionHeaders.Values.SessionMode? = nil,
        serverSideEncryption: AmazonS3Contracts1.Request.CreateSessionHeaders.Values.ServerSideEncryption? = nil,
        sseKmsKeyId: String? = nil,
        sseKmsEncryptionContext: String? = nil,
        bucketKeyEnabled: Bool? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.CreateSessionOutput {
        try await self.contract.createSession(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.CreateSessionHeaders(
                sessionMode: sessionMode,
                serverSideEncryption: serverSideEncryption,
                sseKmsKeyId: sseKmsKeyId,
                sseKmsEncryptionContext: sseKmsEncryptionContext,
                bucketKeyEnabled: bucketKeyEnabled
            )
        ).body
    }

    public func putBucketAnalyticsConfiguration(
        _ query: AmazonS3Contracts1.Request.PutBucketAnalyticsConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.PutBucketAnalyticsConfigurationHeaders,
        _ request: AmazonS3Contracts1.Request.PutBucketAnalyticsConfiguration
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketAnalyticsConfiguration(bucket: self.bucket, query, headers, request)
    }

    public func deleteBucketAnalyticsConfiguration(
        _ query: AmazonS3Contracts1.Request.DeleteBucketAnalyticsConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.DeleteBucketAnalyticsConfigurationHeaders
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketAnalyticsConfiguration(bucket: self.bucket, query, headers)
    }

    public func getBucketCors(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketCorsOutput {
        try await self.contract.getBucketCors(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketCorsHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketCors(_ headers: AmazonS3Contracts1.Request.PutBucketCorsHeaders, _ request: AmazonS3Contracts1.Request.PutBucketCors) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketCors(bucket: self.bucket, headers, request)
    }

    public func deleteBucketCors(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketCors(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketCorsHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketEncryption(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.ServerSideEncryptionConfiguration {
        try await self.contract.getBucketEncryption(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketEncryptionHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketEncryption(_ headers: AmazonS3Contracts1.Request.PutBucketEncryptionHeaders, _ request: AmazonS3Contracts1.Request.PutBucketEncryption) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketEncryption(bucket: self.bucket, headers, request)
    }

    public func deleteBucketEncryption(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketEncryption(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketEncryptionHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketIntelligentTieringConfiguration(
        _ query: AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfigurationHeaders,
        _ request: AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfiguration
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketIntelligentTieringConfiguration(bucket: self.bucket, query, headers, request)
    }

    public func deleteBucketIntelligentTieringConfiguration(
        _ query: AmazonS3Contracts1.Request.DeleteBucketIntelligentTieringConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.DeleteBucketIntelligentTieringConfigurationHeaders
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketIntelligentTieringConfiguration(bucket: self.bucket, query, headers)
    }

    public func putBucketInventoryConfiguration(
        _ query: AmazonS3Contracts1.Request.PutBucketInventoryConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.PutBucketInventoryConfigurationHeaders,
        _ request: AmazonS3Contracts1.Request.PutBucketInventoryConfiguration
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketInventoryConfiguration(bucket: self.bucket, query, headers, request)
    }

    public func deleteBucketInventoryConfiguration(
        _ query: AmazonS3Contracts1.Request.DeleteBucketInventoryConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.DeleteBucketInventoryConfigurationHeaders
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketInventoryConfiguration(bucket: self.bucket, query, headers)
    }

    public func getBucketLifecycleConfiguration(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketLifecycleConfigurationOutput {
        try await self.contract.getBucketLifecycleConfiguration(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketLifecycleConfigurationHeaders(expectedBucketOwner: expectedBucketOwner)).body
    }

    public func putBucketLifecycleConfiguration(
        _ headers: AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders,
        _ request: Amazon.S3.BucketLifecycleConfiguration? = nil
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.putBucketLifecycleConfiguration(bucket: self.bucket, headers, request)
    }

    public func deleteBucketLifecycle(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketLifecycle(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketLifecycleHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketMetricsConfiguration(
        _ query: AmazonS3Contracts1.Request.PutBucketMetricsConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.PutBucketMetricsConfigurationHeaders,
        _ request: AmazonS3Contracts1.Request.PutBucketMetricsConfiguration
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketMetricsConfiguration(bucket: self.bucket, query, headers, request)
    }

    public func deleteBucketMetricsConfiguration(
        _ query: AmazonS3Contracts1.Request.DeleteBucketMetricsConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.DeleteBucketMetricsConfigurationHeaders
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketMetricsConfiguration(bucket: self.bucket, query, headers)
    }

    public func getBucketOwnershipControls(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.OwnershipControls {
        try await self.contract.getBucketOwnershipControls(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketOwnershipControlsHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketOwnershipControls(
        _ headers: AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders,
        _ request: AmazonS3Contracts1.Request.PutBucketOwnershipControls
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketOwnershipControls(bucket: self.bucket, headers, request)
    }

    public func deleteBucketOwnershipControls(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketOwnershipControls(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketOwnershipControlsHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketPolicy(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> String {
        try await self.contract.getBucketPolicy(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketPolicyHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketPolicy(_ headers: AmazonS3Contracts1.Request.PutBucketPolicyHeaders, _ request: String) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketPolicy(bucket: self.bucket, headers, request)
    }

    public func deleteBucketPolicy(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketPolicy(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketPolicyHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketReplication(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.ReplicationConfiguration {
        try await self.contract.getBucketReplication(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketReplicationHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketReplication(_ headers: AmazonS3Contracts1.Request.PutBucketReplicationHeaders, _ request: AmazonS3Contracts1.Request.PutBucketReplication) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketReplication(bucket: self.bucket, headers, request)
    }

    public func deleteBucketReplication(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketReplication(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketReplicationHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketTagging(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketTaggingOutput {
        try await self.contract.getBucketTagging(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketTaggingHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketTagging(_ headers: AmazonS3Contracts1.Request.PutBucketTaggingHeaders, _ request: AmazonS3Contracts1.Request.PutBucketTagging) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketTagging(bucket: self.bucket, headers, request)
    }

    public func deleteBucketTagging(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketTagging(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketTaggingHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketWebsite(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketWebsiteOutput {
        try await self.contract.getBucketWebsite(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketWebsiteHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketWebsite(_ headers: AmazonS3Contracts1.Request.PutBucketWebsiteHeaders, _ request: AmazonS3Contracts1.Request.PutBucketWebsite) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketWebsite(bucket: self.bucket, headers, request)
    }

    public func deleteBucketWebsite(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketWebsite(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketWebsiteHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func deleteObjects(
        _ headers: AmazonS3Contracts1.Request.DeleteObjectsHeaders,
        _ request: AmazonS3Contracts1.Request.DeleteObjects
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.DeleteObjectsOutput {
        try await self.contract.deleteObjects(bucket: self.bucket, headers, request).body
    }

    public func getPublicAccessBlock(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.PublicAccessBlockConfiguration {
        try await self.contract.getPublicAccessBlock(bucket: self.bucket, AmazonS3Contracts1.Request.GetPublicAccessBlockHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putPublicAccessBlock(_ headers: AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders, _ request: AmazonS3Contracts1.Request.PutPublicAccessBlock) async throws(Amazon.S3.Failure) {
        try await self.contract.putPublicAccessBlock(bucket: self.bucket, headers, request)
    }

    public func deletePublicAccessBlock(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deletePublicAccessBlock(bucket: self.bucket, AmazonS3Contracts1.Request.DeletePublicAccessBlockHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketAbac(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.AbacStatus {
        try await self.contract.getBucketAbac(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketAbacHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketAbac(_ headers: AmazonS3Contracts1.Request.PutBucketAbacHeaders, _ request: AmazonS3Contracts1.Request.PutBucketAbac) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketAbac(bucket: self.bucket, headers, request)
    }

    public func getBucketAccelerateConfiguration(expectedBucketOwner: String? = nil, requestPayer: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketAccelerateConfigurationOutput {
        try await self.contract.getBucketAccelerateConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.GetBucketAccelerateConfigurationHeaders(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer)
        ).body
    }

    public func putBucketAccelerateConfiguration(
        _ headers: AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders,
        _ request: AmazonS3Contracts1.Request.PutBucketAccelerateConfiguration
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketAccelerateConfiguration(bucket: self.bucket, headers, request)
    }

    public func getBucketAcl(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketAclOutput {
        try await self.contract.getBucketAcl(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketAclHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketAcl(_ headers: AmazonS3Contracts1.Request.PutBucketAclHeaders, _ request: Amazon.S3.AccessControlPolicy? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketAcl(bucket: self.bucket, headers, request)
    }

    public func getBucketAnalyticsConfiguration(
        _ query: AmazonS3Contracts1.Request.GetBucketAnalyticsConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.GetBucketAnalyticsConfigurationHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.AnalyticsConfiguration {
        try await self.contract.getBucketAnalyticsConfiguration(bucket: self.bucket, query, headers)
    }

    public func getBucketDefaultStorageClass(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.DefaultStorageClassConfiguration {
        try await self.contract.getBucketDefaultStorageClass(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketDefaultStorageClassHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketDefaultStorageClass(
        _ headers: AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders,
        _ request: AmazonS3Contracts1.Request.PutBucketDefaultStorageClass
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketDefaultStorageClass(bucket: self.bucket, headers, request)
    }

    public func getBucketIntelligentTieringConfiguration(
        _ query: AmazonS3Contracts1.Request.GetBucketIntelligentTieringConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.GetBucketIntelligentTieringConfigurationHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.IntelligentTieringConfiguration {
        try await self.contract.getBucketIntelligentTieringConfiguration(bucket: self.bucket, query, headers)
    }

    public func getBucketInventoryConfiguration(
        _ query: AmazonS3Contracts1.Request.GetBucketInventoryConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.GetBucketInventoryConfigurationHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.InventoryConfiguration {
        try await self.contract.getBucketInventoryConfiguration(bucket: self.bucket, query, headers)
    }

    public func getBucketLocation(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> AmazonS3Contracts.API.Reply.GetBucketLocation {
        try await self.contract.getBucketLocation(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketLocationHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketLogging(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketLoggingOutput {
        try await self.contract.getBucketLogging(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketLoggingHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketLogging(_ headers: AmazonS3Contracts1.Request.PutBucketLoggingHeaders, _ request: AmazonS3Contracts1.Request.PutBucketLogging) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketLogging(bucket: self.bucket, headers, request)
    }

    public func getBucketMetricsConfiguration(
        _ query: AmazonS3Contracts1.Request.GetBucketMetricsConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.GetBucketMetricsConfigurationHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.MetricsConfiguration {
        try await self.contract.getBucketMetricsConfiguration(bucket: self.bucket, query, headers)
    }

    public func getBucketNotificationConfiguration(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.NotificationConfiguration {
        try await self.contract.getBucketNotificationConfiguration(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketNotificationConfigurationHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketNotificationConfiguration(
        _ headers: AmazonS3Contracts1.Request.PutBucketNotificationConfigurationHeaders,
        _ request: AmazonS3Contracts1.Request.PutBucketNotificationConfiguration
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketNotificationConfiguration(bucket: self.bucket, headers, request)
    }

    public func getBucketPolicyStatus(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.PolicyStatus {
        try await self.contract.getBucketPolicyStatus(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketPolicyStatusHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketRequestPayment(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketRequestPaymentOutput {
        try await self.contract.getBucketRequestPayment(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketRequestPaymentHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketRequestPayment(
        _ headers: AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders,
        _ request: AmazonS3Contracts1.Request.PutBucketRequestPayment
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketRequestPayment(bucket: self.bucket, headers, request)
    }

    public func getBucketVersioning(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketVersioningOutput {
        try await self.contract.getBucketVersioning(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketVersioningHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketVersioning(_ headers: AmazonS3Contracts1.Request.PutBucketVersioningHeaders, _ request: AmazonS3Contracts1.Request.PutBucketVersioning) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketVersioning(bucket: self.bucket, headers, request)
    }

    public func getObjectLockConfiguration(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.ObjectLockConfiguration {
        try await self.contract.getObjectLockConfiguration(bucket: self.bucket, AmazonS3Contracts1.Request.GetObjectLockConfigurationHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putObjectLockConfiguration(
        _ headers: AmazonS3Contracts1.Request.PutObjectLockConfigurationHeaders,
        _ request: Amazon.S3.ObjectLockConfiguration? = nil
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.putObjectLockConfiguration(bucket: self.bucket, headers, request)
    }

    public func listBucketAnalyticsConfigurations(
        _ query: AmazonS3Contracts1.Request.ListBucketAnalyticsConfigurationsQuery,
        _ headers: AmazonS3Contracts1.Request.ListBucketAnalyticsConfigurationsHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketAnalyticsConfigurationsOutput {
        try await self.contract.listBucketAnalyticsConfigurations(bucket: self.bucket, query, headers)
    }

    public func listBucketIntelligentTieringConfigurations(
        _ query: AmazonS3Contracts1.Request.ListBucketIntelligentTieringConfigurationsQuery,
        _ headers: AmazonS3Contracts1.Request.ListBucketIntelligentTieringConfigurationsHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketIntelligentTieringConfigurationsOutput {
        try await self.contract.listBucketIntelligentTieringConfigurations(bucket: self.bucket, query, headers)
    }

    public func listBucketInventoryConfigurations(
        _ query: AmazonS3Contracts1.Request.ListBucketInventoryConfigurationsQuery,
        _ headers: AmazonS3Contracts1.Request.ListBucketInventoryConfigurationsHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketInventoryConfigurationsOutput {
        try await self.contract.listBucketInventoryConfigurations(bucket: self.bucket, query, headers)
    }

    public func listBucketMetricsConfigurations(
        _ query: AmazonS3Contracts1.Request.ListBucketMetricsConfigurationsQuery,
        _ headers: AmazonS3Contracts1.Request.ListBucketMetricsConfigurationsHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketMetricsConfigurationsOutput {
        try await self.contract.listBucketMetricsConfigurations(bucket: self.bucket, query, headers)
    }

    public func listMultipartUploads(
        _ query: AmazonS3Contracts1.Request.ListMultipartUploadsQuery,
        _ headers: AmazonS3Contracts1.Request.ListMultipartUploadsHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListMultipartUploadsOutput {
        try await self.contract.listMultipartUploads(bucket: self.bucket, query, headers).body
    }

    public func listObjectVersions(
        _ query: AmazonS3Contracts1.Request.ListObjectVersionsQuery,
        _ headers: AmazonS3Contracts1.Request.ListObjectVersionsHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListObjectVersionsOutput {
        try await self.contract.listObjectVersions(bucket: self.bucket, query, headers).body
    }

    public func listObjectsV2(
        _ query: AmazonS3Contracts1.Request.ListObjectsV2Query,
        _ headers: AmazonS3Contracts1.Request.ListObjectsV2Headers
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListObjectsV2Output {
        try await self.contract.listObjectsV2(bucket: self.bucket, query, headers).body
    }

    public func updateBucketMetadataAnnotationTableConfiguration(
        _ headers: AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders,
        _ request: AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfiguration
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.updateBucketMetadataAnnotationTableConfiguration(bucket: self.bucket, headers, request)
    }

    public func updateBucketMetadataInventoryTableConfiguration(
        _ headers: AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders,
        _ request: AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfiguration
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.updateBucketMetadataInventoryTableConfiguration(bucket: self.bucket, headers, request)
    }

    public func updateBucketMetadataJournalTableConfiguration(
        _ headers: AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders,
        _ request: AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfiguration
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.updateBucketMetadataJournalTableConfiguration(bucket: self.bucket, headers, request)
    }

    public func listObjects(
        _ query: AmazonS3Contracts1.Request.ListObjectsQuery,
        _ headers: AmazonS3Contracts1.Request.ListObjectsHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListObjectsOutput {
        try await self.contract.listObjects(bucket: self.bucket, query, headers).body
    }

    public func createBucket(_ headers: AmazonS3Contracts1.Request.CreateBucketHeaders, _ request: Amazon.S3.CreateBucketConfiguration? = nil) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.createBucket(bucket: self.bucket, headers, request)
    }

    public func deleteBucket(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucket(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func headBucket(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.headBucket(bucket: self.bucket, AmazonS3Contracts1.Request.HeadBucketHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func createSessionReply(
        sessionMode: AmazonS3Contracts1.Request.CreateSessionHeaders.Values.SessionMode? = nil,
        serverSideEncryption: AmazonS3Contracts1.Request.CreateSessionHeaders.Values.ServerSideEncryption? = nil,
        sseKmsKeyId: String? = nil,
        sseKmsEncryptionContext: String? = nil,
        bucketKeyEnabled: Bool? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.CreateSessionHeaders, Amazon.S3.CreateSessionOutput> {
        try await self.contract.createSession(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.CreateSessionHeaders(
                sessionMode: sessionMode,
                serverSideEncryption: serverSideEncryption,
                sseKmsKeyId: sseKmsKeyId,
                sseKmsEncryptionContext: sseKmsEncryptionContext,
                bucketKeyEnabled: bucketKeyEnabled
            )
        )
    }

    public func getBucketLifecycleConfigurationReply(
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders, Amazon.S3.GetBucketLifecycleConfigurationOutput> {
        try await self.contract.getBucketLifecycleConfiguration(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketLifecycleConfigurationHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketLifecycleConfigurationReply(
        _ headers: AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders,
        _ request: Amazon.S3.BucketLifecycleConfiguration? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders, HTTP.Reply.Nothing> {
        try await self.contract.putBucketLifecycleConfiguration(bucket: self.bucket, headers, request)
    }

    public func deleteObjectsReply(
        _ headers: AmazonS3Contracts1.Request.DeleteObjectsHeaders,
        _ request: AmazonS3Contracts1.Request.DeleteObjects
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.DeleteObjectsHeaders, Amazon.S3.DeleteObjectsOutput> {
        try await self.contract.deleteObjects(bucket: self.bucket, headers, request)
    }

    public func getBucketAccelerateConfigurationReply(
        expectedBucketOwner: String? = nil,
        requestPayer: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetBucketAccelerateConfigurationHeaders, Amazon.S3.GetBucketAccelerateConfigurationOutput> {
        try await self.contract.getBucketAccelerateConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.GetBucketAccelerateConfigurationHeaders(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer)
        )
    }

    public func putObjectLockConfigurationReply(
        _ headers: AmazonS3Contracts1.Request.PutObjectLockConfigurationHeaders,
        _ request: Amazon.S3.ObjectLockConfiguration? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectLockConfigurationHeaders, HTTP.Reply.Nothing> {
        try await self.contract.putObjectLockConfiguration(bucket: self.bucket, headers, request)
    }

    public func listMultipartUploadsReply(
        _ query: AmazonS3Contracts1.Request.ListMultipartUploadsQuery,
        _ headers: AmazonS3Contracts1.Request.ListMultipartUploadsHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListMultipartUploadsHeaders, Amazon.S3.ListMultipartUploadsOutput> {
        try await self.contract.listMultipartUploads(bucket: self.bucket, query, headers)
    }

    public func listObjectVersionsReply(
        _ query: AmazonS3Contracts1.Request.ListObjectVersionsQuery,
        _ headers: AmazonS3Contracts1.Request.ListObjectVersionsHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListObjectVersionsHeaders, Amazon.S3.ListObjectVersionsOutput> {
        try await self.contract.listObjectVersions(bucket: self.bucket, query, headers)
    }

    public func listObjectsV2Reply(
        _ query: AmazonS3Contracts1.Request.ListObjectsV2Query,
        _ headers: AmazonS3Contracts1.Request.ListObjectsV2Headers
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListObjectsV2Headers, Amazon.S3.ListObjectsV2Output> {
        try await self.contract.listObjectsV2(bucket: self.bucket, query, headers)
    }

    public func listObjectsReply(
        _ query: AmazonS3Contracts1.Request.ListObjectsQuery,
        _ headers: AmazonS3Contracts1.Request.ListObjectsHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListObjectsHeaders, Amazon.S3.ListObjectsOutput> {
        try await self.contract.listObjects(bucket: self.bucket, query, headers)
    }

    public func createBucketReply(
        _ headers: AmazonS3Contracts1.Request.CreateBucketHeaders,
        _ request: Amazon.S3.CreateBucketConfiguration? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.CreateBucketHeaders, HTTP.Reply.Nothing> {
        try await self.contract.createBucket(bucket: self.bucket, headers, request)
    }

    public func headBucketReply(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.HeadBucketHeaders, HTTP.Reply.Nothing> {
        try await self.contract.headBucket(bucket: self.bucket, AmazonS3Contracts1.Request.HeadBucketHeaders(expectedBucketOwner: expectedBucketOwner))
    }
}
