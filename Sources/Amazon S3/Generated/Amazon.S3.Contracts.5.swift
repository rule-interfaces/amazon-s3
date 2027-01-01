public import Amazon_S3_Contracts_1
public import HTTP
public import HTTP_Router_Reply
public import XML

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
        journalTableConfiguration: Amazon.S3.JournalTableConfiguration,
        inventoryTableConfiguration: Amazon.S3.InventoryTableConfiguration? = nil,
        annotationTableConfiguration: Amazon.S3.AnnotationTableConfiguration? = nil,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.createBucketMetadataConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.CreateBucketMetadataConfiguration(
                journalTableConfiguration: journalTableConfiguration,
                inventoryTableConfiguration: inventoryTableConfiguration,
                annotationTableConfiguration: annotationTableConfiguration
            )
        )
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
        s3TablesDestination: Amazon.S3.S3TablesDestination,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.createBucketMetadataTableConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.CreateBucketMetadataTableConfiguration(s3TablesDestination: s3TablesDestination)
        )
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

    public func deleteBucketAnalyticsConfiguration(id: String, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketAnalyticsConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.DeleteBucketAnalyticsConfigurationQuery(id: id),
            AmazonS3Contracts1.Request.DeleteBucketAnalyticsConfigurationHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func getBucketCors(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketCorsOutput {
        try await self.contract.getBucketCors(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketCorsHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketCors(
        corsRules: [Amazon.S3.CORSRule],
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketCorsHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketCors(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketCorsHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.PutBucketCors(corsRules: corsRules)
        )
    }

    public func deleteBucketCors(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketCors(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketCorsHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketEncryption(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.ServerSideEncryptionConfiguration {
        try await self.contract.getBucketEncryption(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketEncryptionHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketEncryption(
        rules: [Amazon.S3.ServerSideEncryptionRule],
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketEncryptionHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketEncryption(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketEncryptionHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.PutBucketEncryption(rules: rules)
        )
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

    public func deleteBucketIntelligentTieringConfiguration(id: String, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketIntelligentTieringConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.DeleteBucketIntelligentTieringConfigurationQuery(id: id),
            AmazonS3Contracts1.Request.DeleteBucketIntelligentTieringConfigurationHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func putBucketInventoryConfiguration(
        _ query: AmazonS3Contracts1.Request.PutBucketInventoryConfigurationQuery,
        _ headers: AmazonS3Contracts1.Request.PutBucketInventoryConfigurationHeaders,
        _ request: AmazonS3Contracts1.Request.PutBucketInventoryConfiguration
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketInventoryConfiguration(bucket: self.bucket, query, headers, request)
    }

    public func deleteBucketInventoryConfiguration(id: String, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketInventoryConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.DeleteBucketInventoryConfigurationQuery(id: id),
            AmazonS3Contracts1.Request.DeleteBucketInventoryConfigurationHeaders(expectedBucketOwner: expectedBucketOwner)
        )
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

    public func deleteBucketMetricsConfiguration(id: String, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketMetricsConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.DeleteBucketMetricsConfigurationQuery(id: id),
            AmazonS3Contracts1.Request.DeleteBucketMetricsConfigurationHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func getBucketOwnershipControls(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.OwnershipControls {
        try await self.contract.getBucketOwnershipControls(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketOwnershipControlsHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketOwnershipControls(
        rules: [Amazon.S3.OwnershipControlsRule],
        contentMd5: String? = nil,
        expectedBucketOwner: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders.Values.ChecksumAlgorithm? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketOwnershipControls(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders(contentMd5: contentMd5, expectedBucketOwner: expectedBucketOwner, checksumAlgorithm: checksumAlgorithm),
            AmazonS3Contracts1.Request.PutBucketOwnershipControls(rules: rules)
        )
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

    public func putBucketReplication(
        role: String,
        rules: [Amazon.S3.ReplicationRule],
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketReplicationHeaders.Values.ChecksumAlgorithm? = nil,
        token: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketReplication(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketReplicationHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, token: token, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.PutBucketReplication(role: role, rules: rules)
        )
    }

    public func deleteBucketReplication(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketReplication(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketReplicationHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketTagging(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketTaggingOutput {
        try await self.contract.getBucketTagging(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketTaggingHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketTagging(
        tagSet: [Amazon.S3.Tag],
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketTaggingHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketTagging(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketTaggingHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.PutBucketTagging(tagSet: tagSet)
        )
    }

    public func deleteBucketTagging(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketTagging(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketTaggingHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketWebsite(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketWebsiteOutput {
        try await self.contract.getBucketWebsite(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketWebsiteHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketWebsite(
        errorDocument: Amazon.S3.ErrorDocument? = nil,
        indexDocument: Amazon.S3.IndexDocument? = nil,
        redirectAllRequestsTo: Amazon.S3.RedirectAllRequestsTo? = nil,
        routingRules: [Amazon.S3.RoutingRule]? = nil,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketWebsiteHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketWebsite(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketWebsiteHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.PutBucketWebsite(errorDocument: errorDocument, indexDocument: indexDocument, redirectAllRequestsTo: redirectAllRequestsTo, routingRules: routingRules)
        )
    }

    public func deleteBucketWebsite(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deleteBucketWebsite(bucket: self.bucket, AmazonS3Contracts1.Request.DeleteBucketWebsiteHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func deleteObjects(
        objects: [Amazon.S3.ObjectIdentifier],
        quiet: Bool? = nil,
        mfa: String? = nil,
        requestPayer: String? = nil,
        bypassGovernanceRetention: Bool? = nil,
        expectedBucketOwner: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.DeleteObjectsHeaders.Values.ChecksumAlgorithm? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.DeleteObjectsOutput {
        try await self.contract.deleteObjects(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.DeleteObjectsHeaders(
                mfa: mfa,
                requestPayer: requestPayer,
                bypassGovernanceRetention: bypassGovernanceRetention,
                expectedBucketOwner: expectedBucketOwner,
                checksumAlgorithm: checksumAlgorithm
            ),
            AmazonS3Contracts1.Request.DeleteObjects(objects: objects, quiet: quiet)
        ).body
    }

    public func getPublicAccessBlock(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.PublicAccessBlockConfiguration {
        try await self.contract.getPublicAccessBlock(bucket: self.bucket, AmazonS3Contracts1.Request.GetPublicAccessBlockHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putPublicAccessBlock(
        blockPublicAcls: Bool? = nil,
        ignorePublicAcls: Bool? = nil,
        blockPublicPolicy: Bool? = nil,
        restrictPublicBuckets: Bool? = nil,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putPublicAccessBlock(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.PutPublicAccessBlock(
                blockPublicAcls: blockPublicAcls,
                ignorePublicAcls: ignorePublicAcls,
                blockPublicPolicy: blockPublicPolicy,
                restrictPublicBuckets: restrictPublicBuckets
            )
        )
    }

    public func deletePublicAccessBlock(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.deletePublicAccessBlock(bucket: self.bucket, AmazonS3Contracts1.Request.DeletePublicAccessBlockHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketAbac(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.AbacStatus {
        try await self.contract.getBucketAbac(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketAbacHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketAbac(
        status: AmazonS3Contracts1.Request.PutBucketAbac.Status? = nil,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAbacHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketAbac(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketAbacHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.PutBucketAbac(status: status)
        )
    }

    public func getBucketAccelerateConfiguration(expectedBucketOwner: String? = nil, requestPayer: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketAccelerateConfigurationOutput {
        try await self.contract.getBucketAccelerateConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.GetBucketAccelerateConfigurationHeaders(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer)
        ).body
    }

    public func putBucketAccelerateConfiguration(
        status: AmazonS3Contracts1.Request.PutBucketAccelerateConfiguration.Status? = nil,
        expectedBucketOwner: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders.Values.ChecksumAlgorithm? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketAccelerateConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders(expectedBucketOwner: expectedBucketOwner, checksumAlgorithm: checksumAlgorithm),
            AmazonS3Contracts1.Request.PutBucketAccelerateConfiguration(status: status)
        )
    }

    public func getBucketAcl(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketAclOutput {
        try await self.contract.getBucketAcl(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketAclHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketAcl(_ headers: AmazonS3Contracts1.Request.PutBucketAclHeaders, _ request: Amazon.S3.AccessControlPolicy? = nil) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketAcl(bucket: self.bucket, headers, request)
    }

    public func getBucketAnalyticsConfiguration(id: String, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.AnalyticsConfiguration {
        try await self.contract.getBucketAnalyticsConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.GetBucketAnalyticsConfigurationQuery(id: id),
            AmazonS3Contracts1.Request.GetBucketAnalyticsConfigurationHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func getBucketDefaultStorageClass(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.DefaultStorageClassConfiguration {
        try await self.contract.getBucketDefaultStorageClass(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketDefaultStorageClassHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketDefaultStorageClass(
        defaultStorageClass: AmazonS3Contracts1.Request.PutBucketDefaultStorageClass.DefaultStorageClass,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketDefaultStorageClass(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.PutBucketDefaultStorageClass(defaultStorageClass: defaultStorageClass)
        )
    }

    public func getBucketIntelligentTieringConfiguration(id: String, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.IntelligentTieringConfiguration {
        try await self.contract.getBucketIntelligentTieringConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.GetBucketIntelligentTieringConfigurationQuery(id: id),
            AmazonS3Contracts1.Request.GetBucketIntelligentTieringConfigurationHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func getBucketInventoryConfiguration(id: String, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.InventoryConfiguration {
        try await self.contract.getBucketInventoryConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.GetBucketInventoryConfigurationQuery(id: id),
            AmazonS3Contracts1.Request.GetBucketInventoryConfigurationHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func getBucketLocation(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> AmazonS3Contracts.API.Reply.GetBucketLocation {
        try await self.contract.getBucketLocation(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketLocationHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketLogging(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketLoggingOutput {
        try await self.contract.getBucketLogging(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketLoggingHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketLogging(
        loggingEnabled: Amazon.S3.LoggingEnabled? = nil,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketLoggingHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketLogging(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketLoggingHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.PutBucketLogging(loggingEnabled: loggingEnabled)
        )
    }

    public func getBucketMetricsConfiguration(id: String, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.MetricsConfiguration {
        try await self.contract.getBucketMetricsConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.GetBucketMetricsConfigurationQuery(id: id),
            AmazonS3Contracts1.Request.GetBucketMetricsConfigurationHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func getBucketNotificationConfiguration(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.NotificationConfiguration {
        try await self.contract.getBucketNotificationConfiguration(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketNotificationConfigurationHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketNotificationConfiguration(
        topicConfigurations: [Amazon.S3.TopicConfiguration]? = nil,
        queueConfigurations: [Amazon.S3.QueueConfiguration]? = nil,
        lambdaFunctionConfigurations: [Amazon.S3.LambdaFunctionConfiguration]? = nil,
        eventBridgeConfiguration: XML? = nil,
        expectedBucketOwner: String? = nil,
        skipDestinationValidation: Bool? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketNotificationConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketNotificationConfigurationHeaders(expectedBucketOwner: expectedBucketOwner, skipDestinationValidation: skipDestinationValidation),
            AmazonS3Contracts1.Request.PutBucketNotificationConfiguration(
                topicConfigurations: topicConfigurations,
                queueConfigurations: queueConfigurations,
                lambdaFunctionConfigurations: lambdaFunctionConfigurations,
                eventBridgeConfiguration: eventBridgeConfiguration
            )
        )
    }

    public func getBucketPolicyStatus(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.PolicyStatus {
        try await self.contract.getBucketPolicyStatus(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketPolicyStatusHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func getBucketRequestPayment(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketRequestPaymentOutput {
        try await self.contract.getBucketRequestPayment(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketRequestPaymentHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketRequestPayment(
        payer: AmazonS3Contracts1.Request.PutBucketRequestPayment.Payer,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketRequestPayment(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.PutBucketRequestPayment(payer: payer)
        )
    }

    public func getBucketVersioning(expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketVersioningOutput {
        try await self.contract.getBucketVersioning(bucket: self.bucket, AmazonS3Contracts1.Request.GetBucketVersioningHeaders(expectedBucketOwner: expectedBucketOwner))
    }

    public func putBucketVersioning(
        mfaDelete: AmazonS3Contracts1.Request.PutBucketVersioning.MFADelete? = nil,
        status: AmazonS3Contracts1.Request.PutBucketVersioning.Status? = nil,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketVersioningHeaders.Values.ChecksumAlgorithm? = nil,
        mfa: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.putBucketVersioning(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.PutBucketVersioningHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, mfa: mfa, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.PutBucketVersioning(mfaDelete: mfaDelete, status: status)
        )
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
        continuationToken: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketAnalyticsConfigurationsOutput {
        try await self.contract.listBucketAnalyticsConfigurations(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.ListBucketAnalyticsConfigurationsQuery(continuationToken: continuationToken),
            AmazonS3Contracts1.Request.ListBucketAnalyticsConfigurationsHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func listBucketIntelligentTieringConfigurations(
        continuationToken: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketIntelligentTieringConfigurationsOutput {
        try await self.contract.listBucketIntelligentTieringConfigurations(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.ListBucketIntelligentTieringConfigurationsQuery(continuationToken: continuationToken),
            AmazonS3Contracts1.Request.ListBucketIntelligentTieringConfigurationsHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func listBucketInventoryConfigurations(
        continuationToken: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketInventoryConfigurationsOutput {
        try await self.contract.listBucketInventoryConfigurations(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.ListBucketInventoryConfigurationsQuery(continuationToken: continuationToken),
            AmazonS3Contracts1.Request.ListBucketInventoryConfigurationsHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func listBucketMetricsConfigurations(
        continuationToken: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketMetricsConfigurationsOutput {
        try await self.contract.listBucketMetricsConfigurations(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.ListBucketMetricsConfigurationsQuery(continuationToken: continuationToken),
            AmazonS3Contracts1.Request.ListBucketMetricsConfigurationsHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func listMultipartUploads(
        delimiter: String? = nil,
        encodingType: String? = nil,
        keyMarker: String? = nil,
        maxUploads: Int32? = nil,
        prefix: String? = nil,
        uploadIdMarker: String? = nil,
        expectedBucketOwner: String? = nil,
        requestPayer: String? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListMultipartUploadsOutput {
        try await self.contract.listMultipartUploads(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.ListMultipartUploadsQuery(
                delimiter: delimiter,
                encodingType: encodingType,
                keyMarker: keyMarker,
                maxUploads: maxUploads,
                prefix: prefix,
                uploadIdMarker: uploadIdMarker
            ),
            AmazonS3Contracts1.Request.ListMultipartUploadsHeaders(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer)
        ).body
    }

    public func listObjectVersions(
        delimiter: String? = nil,
        encodingType: String? = nil,
        keyMarker: String? = nil,
        maxKeys: Int32? = nil,
        prefix: String? = nil,
        versionIdMarker: String? = nil,
        expectedBucketOwner: String? = nil,
        requestPayer: String? = nil,
        optionalObjectAttributes: [String]? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListObjectVersionsOutput {
        try await self.contract.listObjectVersions(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.ListObjectVersionsQuery(
                delimiter: delimiter,
                encodingType: encodingType,
                keyMarker: keyMarker,
                maxKeys: maxKeys,
                prefix: prefix,
                versionIdMarker: versionIdMarker
            ),
            AmazonS3Contracts1.Request.ListObjectVersionsHeaders(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer, optionalObjectAttributes: optionalObjectAttributes)
        ).body
    }

    public func listObjectsV2(
        delimiter: String? = nil,
        encodingType: String? = nil,
        maxKeys: Int32? = nil,
        prefix: String? = nil,
        continuationToken: String? = nil,
        fetchOwner: Bool? = nil,
        startAfter: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        optionalObjectAttributes: [String]? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListObjectsV2Output {
        try await self.contract.listObjectsV2(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.ListObjectsV2Query(
                delimiter: delimiter,
                encodingType: encodingType,
                maxKeys: maxKeys,
                prefix: prefix,
                continuationToken: continuationToken,
                fetchOwner: fetchOwner,
                startAfter: startAfter
            ),
            AmazonS3Contracts1.Request.ListObjectsV2Headers(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, optionalObjectAttributes: optionalObjectAttributes)
        ).body
    }

    public func updateBucketMetadataAnnotationTableConfiguration(
        configurationState: AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfiguration.ConfigurationState,
        encryptionConfiguration: Amazon.S3.MetadataTableEncryptionConfiguration? = nil,
        role: String? = nil,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.updateBucketMetadataAnnotationTableConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfiguration(configurationState: configurationState, encryptionConfiguration: encryptionConfiguration, role: role)
        )
    }

    public func updateBucketMetadataInventoryTableConfiguration(
        configurationState: AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfiguration.ConfigurationState,
        encryptionConfiguration: Amazon.S3.MetadataTableEncryptionConfiguration? = nil,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.updateBucketMetadataInventoryTableConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfiguration(configurationState: configurationState, encryptionConfiguration: encryptionConfiguration)
        )
    }

    public func updateBucketMetadataJournalTableConfiguration(
        recordExpiration: Amazon.S3.RecordExpiration,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.updateBucketMetadataJournalTableConfiguration(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner),
            AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfiguration(recordExpiration: recordExpiration)
        )
    }

    public func listObjects(
        delimiter: String? = nil,
        encodingType: String? = nil,
        marker: String? = nil,
        maxKeys: Int32? = nil,
        prefix: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        optionalObjectAttributes: [String]? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListObjectsOutput {
        try await self.contract.listObjects(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.ListObjectsQuery(delimiter: delimiter, encodingType: encodingType, marker: marker, maxKeys: maxKeys, prefix: prefix),
            AmazonS3Contracts1.Request.ListObjectsHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, optionalObjectAttributes: optionalObjectAttributes)
        ).body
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
        objects: [Amazon.S3.ObjectIdentifier],
        quiet: Bool? = nil,
        mfa: String? = nil,
        requestPayer: String? = nil,
        bypassGovernanceRetention: Bool? = nil,
        expectedBucketOwner: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.DeleteObjectsHeaders.Values.ChecksumAlgorithm? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.DeleteObjectsHeaders, Amazon.S3.DeleteObjectsOutput> {
        try await self.contract.deleteObjects(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.DeleteObjectsHeaders(
                mfa: mfa,
                requestPayer: requestPayer,
                bypassGovernanceRetention: bypassGovernanceRetention,
                expectedBucketOwner: expectedBucketOwner,
                checksumAlgorithm: checksumAlgorithm
            ),
            AmazonS3Contracts1.Request.DeleteObjects(objects: objects, quiet: quiet)
        )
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
        delimiter: String? = nil,
        encodingType: String? = nil,
        keyMarker: String? = nil,
        maxUploads: Int32? = nil,
        prefix: String? = nil,
        uploadIdMarker: String? = nil,
        expectedBucketOwner: String? = nil,
        requestPayer: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListMultipartUploadsHeaders, Amazon.S3.ListMultipartUploadsOutput> {
        try await self.contract.listMultipartUploads(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.ListMultipartUploadsQuery(
                delimiter: delimiter,
                encodingType: encodingType,
                keyMarker: keyMarker,
                maxUploads: maxUploads,
                prefix: prefix,
                uploadIdMarker: uploadIdMarker
            ),
            AmazonS3Contracts1.Request.ListMultipartUploadsHeaders(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer)
        )
    }

    public func listObjectVersionsReply(
        delimiter: String? = nil,
        encodingType: String? = nil,
        keyMarker: String? = nil,
        maxKeys: Int32? = nil,
        prefix: String? = nil,
        versionIdMarker: String? = nil,
        expectedBucketOwner: String? = nil,
        requestPayer: String? = nil,
        optionalObjectAttributes: [String]? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListObjectVersionsHeaders, Amazon.S3.ListObjectVersionsOutput> {
        try await self.contract.listObjectVersions(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.ListObjectVersionsQuery(
                delimiter: delimiter,
                encodingType: encodingType,
                keyMarker: keyMarker,
                maxKeys: maxKeys,
                prefix: prefix,
                versionIdMarker: versionIdMarker
            ),
            AmazonS3Contracts1.Request.ListObjectVersionsHeaders(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer, optionalObjectAttributes: optionalObjectAttributes)
        )
    }

    public func listObjectsV2Reply(
        delimiter: String? = nil,
        encodingType: String? = nil,
        maxKeys: Int32? = nil,
        prefix: String? = nil,
        continuationToken: String? = nil,
        fetchOwner: Bool? = nil,
        startAfter: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        optionalObjectAttributes: [String]? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListObjectsV2Headers, Amazon.S3.ListObjectsV2Output> {
        try await self.contract.listObjectsV2(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.ListObjectsV2Query(
                delimiter: delimiter,
                encodingType: encodingType,
                maxKeys: maxKeys,
                prefix: prefix,
                continuationToken: continuationToken,
                fetchOwner: fetchOwner,
                startAfter: startAfter
            ),
            AmazonS3Contracts1.Request.ListObjectsV2Headers(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, optionalObjectAttributes: optionalObjectAttributes)
        )
    }

    public func listObjectsReply(
        delimiter: String? = nil,
        encodingType: String? = nil,
        marker: String? = nil,
        maxKeys: Int32? = nil,
        prefix: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        optionalObjectAttributes: [String]? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListObjectsHeaders, Amazon.S3.ListObjectsOutput> {
        try await self.contract.listObjects(
            bucket: self.bucket,
            AmazonS3Contracts1.Request.ListObjectsQuery(delimiter: delimiter, encodingType: encodingType, marker: marker, maxKeys: maxKeys, prefix: prefix),
            AmazonS3Contracts1.Request.ListObjectsHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, optionalObjectAttributes: optionalObjectAttributes)
        )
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
