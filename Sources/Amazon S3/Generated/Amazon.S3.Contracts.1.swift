public import Amazon_S3_Contracts_1
public import Amazon_S3_Types
public import Byte
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import HTTP_Router_XML
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
import JSON
public import XML

extension AmazonS3Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var objectLambda: AmazonS3Contracts1.ObjectLambda { get }
            func abortMultipartUpload(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.AbortMultipartUploadQuery,
                _ headers: AmazonS3Contracts1.Request.AbortMultipartUploadHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.AbortMultipartUploadHeaders, HTTP.Reply.Nothing>
            func copyObject(
                bucket: String,
                key: String,
                _ headers: AmazonS3Contracts1.Request.CopyObjectHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.CopyObjectHeaders, Amazon.S3.CopyObjectResult>
            func getBucketMetadataConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.GetBucketMetadataConfigurationHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketMetadataConfigurationResult
            func createBucketMetadataConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders,
                _ request: AmazonS3Contracts1.Request.CreateBucketMetadataConfiguration
            ) async throws(Amazon.S3.Failure)
            func deleteBucketMetadataConfiguration(bucket: String, _ headers: AmazonS3Contracts1.Request.DeleteBucketMetadataConfigurationHeaders) async throws(Amazon.S3.Failure)
            func getBucketMetadataTableConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.GetBucketMetadataTableConfigurationHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketMetadataTableConfigurationResult
            func createBucketMetadataTableConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders,
                _ request: AmazonS3Contracts1.Request.CreateBucketMetadataTableConfiguration
            ) async throws(Amazon.S3.Failure)
            func deleteBucketMetadataTableConfiguration(bucket: String, _ headers: AmazonS3Contracts1.Request.DeleteBucketMetadataTableConfigurationHeaders) async throws(Amazon.S3.Failure)
            func createMultipartUpload(
                bucket: String,
                key: String,
                _ headers: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders, Amazon.S3.CreateMultipartUploadOutput>
            func createSession(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.CreateSessionHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.CreateSessionHeaders, Amazon.S3.CreateSessionOutput>
            func putBucketAnalyticsConfiguration(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.PutBucketAnalyticsConfigurationQuery,
                _ headers: AmazonS3Contracts1.Request.PutBucketAnalyticsConfigurationHeaders,
                _ request: AmazonS3Contracts1.Request.PutBucketAnalyticsConfiguration
            ) async throws(Amazon.S3.Failure)
            func deleteBucketAnalyticsConfiguration(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.DeleteBucketAnalyticsConfigurationQuery,
                _ headers: AmazonS3Contracts1.Request.DeleteBucketAnalyticsConfigurationHeaders
            ) async throws(Amazon.S3.Failure)
            func getBucketCors(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketCorsHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketCorsOutput
            func putBucketCors(bucket: String, _ headers: AmazonS3Contracts1.Request.PutBucketCorsHeaders, _ request: AmazonS3Contracts1.Request.PutBucketCors) async throws(Amazon.S3.Failure)
            func deleteBucketCors(bucket: String, _ headers: AmazonS3Contracts1.Request.DeleteBucketCorsHeaders) async throws(Amazon.S3.Failure)
            func getBucketEncryption(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketEncryptionHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.ServerSideEncryptionConfiguration
            func putBucketEncryption(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.PutBucketEncryptionHeaders,
                _ request: AmazonS3Contracts1.Request.PutBucketEncryption
            ) async throws(Amazon.S3.Failure)
            func deleteBucketEncryption(bucket: String, _ headers: AmazonS3Contracts1.Request.DeleteBucketEncryptionHeaders) async throws(Amazon.S3.Failure)
            func putBucketIntelligentTieringConfiguration(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfigurationQuery,
                _ headers: AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfigurationHeaders,
                _ request: AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfiguration
            ) async throws(Amazon.S3.Failure)
            func deleteBucketIntelligentTieringConfiguration(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.DeleteBucketIntelligentTieringConfigurationQuery,
                _ headers: AmazonS3Contracts1.Request.DeleteBucketIntelligentTieringConfigurationHeaders
            ) async throws(Amazon.S3.Failure)
            func putBucketInventoryConfiguration(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.PutBucketInventoryConfigurationQuery,
                _ headers: AmazonS3Contracts1.Request.PutBucketInventoryConfigurationHeaders,
                _ request: AmazonS3Contracts1.Request.PutBucketInventoryConfiguration
            ) async throws(Amazon.S3.Failure)
            func deleteBucketInventoryConfiguration(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.DeleteBucketInventoryConfigurationQuery,
                _ headers: AmazonS3Contracts1.Request.DeleteBucketInventoryConfigurationHeaders
            ) async throws(Amazon.S3.Failure)
            func getBucketLifecycleConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.GetBucketLifecycleConfigurationHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders, Amazon.S3.GetBucketLifecycleConfigurationOutput>
            func putBucketLifecycleConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders,
                _ request: Amazon.S3.BucketLifecycleConfiguration?
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders, HTTP.Reply.Nothing>
            func deleteBucketLifecycle(bucket: String, _ headers: AmazonS3Contracts1.Request.DeleteBucketLifecycleHeaders) async throws(Amazon.S3.Failure)
            func putBucketMetricsConfiguration(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.PutBucketMetricsConfigurationQuery,
                _ headers: AmazonS3Contracts1.Request.PutBucketMetricsConfigurationHeaders,
                _ request: AmazonS3Contracts1.Request.PutBucketMetricsConfiguration
            ) async throws(Amazon.S3.Failure)
            func deleteBucketMetricsConfiguration(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.DeleteBucketMetricsConfigurationQuery,
                _ headers: AmazonS3Contracts1.Request.DeleteBucketMetricsConfigurationHeaders
            ) async throws(Amazon.S3.Failure)
            func getBucketOwnershipControls(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketOwnershipControlsHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.OwnershipControls
            func putBucketOwnershipControls(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders,
                _ request: AmazonS3Contracts1.Request.PutBucketOwnershipControls
            ) async throws(Amazon.S3.Failure)
            func deleteBucketOwnershipControls(bucket: String, _ headers: AmazonS3Contracts1.Request.DeleteBucketOwnershipControlsHeaders) async throws(Amazon.S3.Failure)
            func getBucketPolicy(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketPolicyHeaders) async throws(Amazon.S3.Failure) -> String
            func putBucketPolicy(bucket: String, _ headers: AmazonS3Contracts1.Request.PutBucketPolicyHeaders, _ request: String) async throws(Amazon.S3.Failure)
            func deleteBucketPolicy(bucket: String, _ headers: AmazonS3Contracts1.Request.DeleteBucketPolicyHeaders) async throws(Amazon.S3.Failure)
            func getBucketReplication(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketReplicationHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.ReplicationConfiguration
            func putBucketReplication(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.PutBucketReplicationHeaders,
                _ request: AmazonS3Contracts1.Request.PutBucketReplication
            ) async throws(Amazon.S3.Failure)
            func deleteBucketReplication(bucket: String, _ headers: AmazonS3Contracts1.Request.DeleteBucketReplicationHeaders) async throws(Amazon.S3.Failure)
            func getBucketTagging(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketTaggingHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketTaggingOutput
            func putBucketTagging(bucket: String, _ headers: AmazonS3Contracts1.Request.PutBucketTaggingHeaders, _ request: AmazonS3Contracts1.Request.PutBucketTagging) async throws(Amazon.S3.Failure)
            func deleteBucketTagging(bucket: String, _ headers: AmazonS3Contracts1.Request.DeleteBucketTaggingHeaders) async throws(Amazon.S3.Failure)
            func getBucketWebsite(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketWebsiteHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketWebsiteOutput
            func putBucketWebsite(bucket: String, _ headers: AmazonS3Contracts1.Request.PutBucketWebsiteHeaders, _ request: AmazonS3Contracts1.Request.PutBucketWebsite) async throws(Amazon.S3.Failure)
            func deleteBucketWebsite(bucket: String, _ headers: AmazonS3Contracts1.Request.DeleteBucketWebsiteHeaders) async throws(Amazon.S3.Failure)
            func deleteObject(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.DeleteObjectQuery,
                _ headers: AmazonS3Contracts1.Request.DeleteObjectHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.DeleteObjectHeaders, HTTP.Reply.Nothing>
            func putObjectAnnotation(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.PutObjectAnnotationQuery,
                _ headers: AmazonS3Contracts1.Request.PutObjectAnnotationHeaders,
                _ request: [Byte]
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders, Amazon.S3.PutObjectAnnotationOutput>
            func deleteObjectAnnotation(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.DeleteObjectAnnotationQuery,
                _ headers: AmazonS3Contracts1.Request.DeleteObjectAnnotationHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.DeleteObjectAnnotationHeaders, HTTP.Reply.Nothing>
            func getObjectTagging(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.GetObjectTaggingQuery,
                _ headers: AmazonS3Contracts1.Request.GetObjectTaggingHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectTaggingHeaders, Amazon.S3.GetObjectTaggingOutput>
            func putObjectTagging(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.PutObjectTaggingQuery,
                _ headers: AmazonS3Contracts1.Request.PutObjectTaggingHeaders,
                _ request: AmazonS3Contracts1.Request.PutObjectTagging
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectTaggingHeaders, HTTP.Reply.Nothing>
            func deleteObjectTagging(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.DeleteObjectTaggingQuery,
                _ headers: AmazonS3Contracts1.Request.DeleteObjectTaggingHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.DeleteObjectTaggingHeaders, HTTP.Reply.Nothing>
            func deleteObjects(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.DeleteObjectsHeaders,
                _ request: AmazonS3Contracts1.Request.DeleteObjects
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.DeleteObjectsHeaders, Amazon.S3.DeleteObjectsOutput>
            func getPublicAccessBlock(bucket: String, _ headers: AmazonS3Contracts1.Request.GetPublicAccessBlockHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.PublicAccessBlockConfiguration
            func putPublicAccessBlock(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders,
                _ request: AmazonS3Contracts1.Request.PutPublicAccessBlock
            ) async throws(Amazon.S3.Failure)
            func deletePublicAccessBlock(bucket: String, _ headers: AmazonS3Contracts1.Request.DeletePublicAccessBlockHeaders) async throws(Amazon.S3.Failure)
            func getBucketAbac(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketAbacHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.AbacStatus
            func putBucketAbac(bucket: String, _ headers: AmazonS3Contracts1.Request.PutBucketAbacHeaders, _ request: AmazonS3Contracts1.Request.PutBucketAbac) async throws(Amazon.S3.Failure)
            func getBucketAccelerateConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.GetBucketAccelerateConfigurationHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetBucketAccelerateConfigurationHeaders, Amazon.S3.GetBucketAccelerateConfigurationOutput>
            func putBucketAccelerateConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders,
                _ request: AmazonS3Contracts1.Request.PutBucketAccelerateConfiguration
            ) async throws(Amazon.S3.Failure)
            func getBucketAcl(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketAclHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketAclOutput
            func putBucketAcl(bucket: String, _ headers: AmazonS3Contracts1.Request.PutBucketAclHeaders, _ request: Amazon.S3.AccessControlPolicy?) async throws(Amazon.S3.Failure)
            func getBucketAnalyticsConfiguration(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.GetBucketAnalyticsConfigurationQuery,
                _ headers: AmazonS3Contracts1.Request.GetBucketAnalyticsConfigurationHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.AnalyticsConfiguration
            func getBucketDefaultStorageClass(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.GetBucketDefaultStorageClassHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.DefaultStorageClassConfiguration
            func putBucketDefaultStorageClass(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders,
                _ request: AmazonS3Contracts1.Request.PutBucketDefaultStorageClass
            ) async throws(Amazon.S3.Failure)
            func getBucketIntelligentTieringConfiguration(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.GetBucketIntelligentTieringConfigurationQuery,
                _ headers: AmazonS3Contracts1.Request.GetBucketIntelligentTieringConfigurationHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.IntelligentTieringConfiguration
            func getBucketInventoryConfiguration(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.GetBucketInventoryConfigurationQuery,
                _ headers: AmazonS3Contracts1.Request.GetBucketInventoryConfigurationHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.InventoryConfiguration
            func getBucketLocation(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketLocationHeaders) async throws(Amazon.S3.Failure) -> AmazonS3Contracts.API.Reply.GetBucketLocation
            func getBucketLogging(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketLoggingHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketLoggingOutput
            func putBucketLogging(bucket: String, _ headers: AmazonS3Contracts1.Request.PutBucketLoggingHeaders, _ request: AmazonS3Contracts1.Request.PutBucketLogging) async throws(Amazon.S3.Failure)
            func getBucketMetricsConfiguration(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.GetBucketMetricsConfigurationQuery,
                _ headers: AmazonS3Contracts1.Request.GetBucketMetricsConfigurationHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.MetricsConfiguration
            func getBucketNotificationConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.GetBucketNotificationConfigurationHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.NotificationConfiguration
            func putBucketNotificationConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.PutBucketNotificationConfigurationHeaders,
                _ request: AmazonS3Contracts1.Request.PutBucketNotificationConfiguration
            ) async throws(Amazon.S3.Failure)
            func getBucketPolicyStatus(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketPolicyStatusHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.PolicyStatus
            func getBucketRequestPayment(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.GetBucketRequestPaymentHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketRequestPaymentOutput
            func putBucketRequestPayment(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders,
                _ request: AmazonS3Contracts1.Request.PutBucketRequestPayment
            ) async throws(Amazon.S3.Failure)
            func getBucketVersioning(bucket: String, _ headers: AmazonS3Contracts1.Request.GetBucketVersioningHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.GetBucketVersioningOutput
            func putBucketVersioning(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.PutBucketVersioningHeaders,
                _ request: AmazonS3Contracts1.Request.PutBucketVersioning
            ) async throws(Amazon.S3.Failure)
            func getObject(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.GetObjectQuery,
                _ headers: AmazonS3Contracts1.Request.GetObjectHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectHeaders, [Byte]>
            func getObjectAcl(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.GetObjectAclQuery,
                _ headers: AmazonS3Contracts1.Request.GetObjectAclHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectAclHeaders, Amazon.S3.GetObjectAclOutput>
            func putObjectAcl(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.PutObjectAclQuery,
                _ headers: AmazonS3Contracts1.Request.PutObjectAclHeaders,
                _ request: Amazon.S3.AccessControlPolicy?
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectAclHeaders, HTTP.Reply.Nothing>
            func getObjectAnnotation(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.GetObjectAnnotationQuery,
                _ headers: AmazonS3Contracts1.Request.GetObjectAnnotationHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders, [Byte]>
            func getObjectAttributes(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.GetObjectAttributesQuery,
                _ headers: AmazonS3Contracts1.Request.GetObjectAttributesHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectAttributesHeaders, Amazon.S3.GetObjectAttributesOutput>
            func getObjectLegalHold(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.GetObjectLegalHoldQuery,
                _ headers: AmazonS3Contracts1.Request.GetObjectLegalHoldHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.ObjectLockLegalHold
            func putObjectLegalHold(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.PutObjectLegalHoldQuery,
                _ headers: AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders,
                _ request: Amazon.S3.ObjectLockLegalHold?
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectLegalHoldHeaders, HTTP.Reply.Nothing>
            func getObjectLockConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.GetObjectLockConfigurationHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.ObjectLockConfiguration
            func putObjectLockConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.PutObjectLockConfigurationHeaders,
                _ request: Amazon.S3.ObjectLockConfiguration?
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectLockConfigurationHeaders, HTTP.Reply.Nothing>
            func getObjectRetention(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.GetObjectRetentionQuery,
                _ headers: AmazonS3Contracts1.Request.GetObjectRetentionHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.ObjectLockRetention
            func putObjectRetention(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.PutObjectRetentionQuery,
                _ headers: AmazonS3Contracts1.Request.PutObjectRetentionHeaders,
                _ request: Amazon.S3.ObjectLockRetention?
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectRetentionHeaders, HTTP.Reply.Nothing>
            func getObjectTorrent(
                bucket: String,
                key: String,
                _ headers: AmazonS3Contracts1.Request.GetObjectTorrentHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectTorrentHeaders, [Byte]>
            func getPart(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.GetPartQuery,
                _ headers: AmazonS3Contracts1.Request.GetPartHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetPartHeaders, [Byte]>
            func listBucketAnalyticsConfigurations(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.ListBucketAnalyticsConfigurationsQuery,
                _ headers: AmazonS3Contracts1.Request.ListBucketAnalyticsConfigurationsHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketAnalyticsConfigurationsOutput
            func listBucketIntelligentTieringConfigurations(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.ListBucketIntelligentTieringConfigurationsQuery,
                _ headers: AmazonS3Contracts1.Request.ListBucketIntelligentTieringConfigurationsHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketIntelligentTieringConfigurationsOutput
            func listBucketInventoryConfigurations(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.ListBucketInventoryConfigurationsQuery,
                _ headers: AmazonS3Contracts1.Request.ListBucketInventoryConfigurationsHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketInventoryConfigurationsOutput
            func listBucketMetricsConfigurations(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.ListBucketMetricsConfigurationsQuery,
                _ headers: AmazonS3Contracts1.Request.ListBucketMetricsConfigurationsHeaders
            ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketMetricsConfigurationsOutput
            func listBuckets(_ query: AmazonS3Contracts1.Request.ListBucketsQuery) async throws(Amazon.S3.Failure) -> Amazon.S3.ListBucketsOutput
            func listDirectoryBuckets(_ query: AmazonS3Contracts1.Request.ListDirectoryBucketsQuery) async throws(Amazon.S3.Failure) -> Amazon.S3.ListDirectoryBucketsOutput
            func listMultipartUploads(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.ListMultipartUploadsQuery,
                _ headers: AmazonS3Contracts1.Request.ListMultipartUploadsHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListMultipartUploadsHeaders, Amazon.S3.ListMultipartUploadsOutput>
            func listObjectAnnotations(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.ListObjectAnnotationsQuery,
                _ headers: AmazonS3Contracts1.Request.ListObjectAnnotationsHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListObjectAnnotationsHeaders, Amazon.S3.ListObjectAnnotationsOutput>
            func listObjectVersions(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.ListObjectVersionsQuery,
                _ headers: AmazonS3Contracts1.Request.ListObjectVersionsHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListObjectVersionsHeaders, Amazon.S3.ListObjectVersionsOutput>
            func listObjectsV2(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.ListObjectsV2Query,
                _ headers: AmazonS3Contracts1.Request.ListObjectsV2Headers
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListObjectsV2Headers, Amazon.S3.ListObjectsV2Output>
            func listParts(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.ListPartsQuery,
                _ headers: AmazonS3Contracts1.Request.ListPartsHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListPartsHeaders, Amazon.S3.ListPartsOutput>
            func putObject(
                bucket: String,
                key: String,
                _ headers: AmazonS3Contracts1.Request.PutObjectHeaders,
                _ request: HTTP.Body.Media
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectHeaders, HTTP.Reply.Nothing>
            func renameObject(bucket: String, key: String, _ headers: AmazonS3Contracts1.Request.RenameObjectHeaders) async throws(Amazon.S3.Failure)
            func restoreObject(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.RestoreObjectQuery,
                _ headers: AmazonS3Contracts1.Request.RestoreObjectHeaders,
                _ request: Amazon.S3.RestoreRequest?
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.RestoreObjectHeaders, HTTP.Reply.Nothing>
            func selectObjectContent(
                bucket: String,
                key: String,
                _ headers: AmazonS3Contracts1.Request.SelectObjectContentHeaders,
                _ request: AmazonS3Contracts1.Request.SelectObjectContent
            ) async throws(Amazon.S3.Failure) -> HTTP.Stream<Amazon.S3.SelectObjectContentEventStream, Amazon.S3.Failure>
            func updateBucketMetadataAnnotationTableConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders,
                _ request: AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfiguration
            ) async throws(Amazon.S3.Failure)
            func updateBucketMetadataInventoryTableConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders,
                _ request: AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfiguration
            ) async throws(Amazon.S3.Failure)
            func updateBucketMetadataJournalTableConfiguration(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders,
                _ request: AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfiguration
            ) async throws(Amazon.S3.Failure)
            func updateObjectEncryption(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.UpdateObjectEncryptionQuery,
                _ headers: AmazonS3Contracts1.Request.UpdateObjectEncryptionHeaders,
                _ request: Amazon.S3.ObjectEncryption
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.UpdateObjectEncryptionHeaders, HTTP.Reply.Nothing>
            func uploadPart(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.UploadPartQuery,
                _ headers: AmazonS3Contracts1.Request.UploadPartHeaders,
                _ request: [Byte]
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.UploadPartHeaders, HTTP.Reply.Nothing>
            func uploadPartCopy(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.UploadPartCopyQuery,
                _ headers: AmazonS3Contracts1.Request.UploadPartCopyHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.UploadPartCopyHeaders, Amazon.S3.CopyPartResult>
            func completeMultipartUpload(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.CompleteMultipartUploadQuery,
                _ headers: AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders,
                _ request: Amazon.S3.CompletedMultipartUpload?
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders, Amazon.S3.CompleteMultipartUploadOutput>
            func headObject(
                bucket: String,
                key: String,
                _ query: AmazonS3Contracts1.Request.HeadObjectQuery,
                _ headers: AmazonS3Contracts1.Request.HeadObjectHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.HeadObjectHeaders, HTTP.Reply.Nothing>
            func listObjects(
                bucket: String,
                _ query: AmazonS3Contracts1.Request.ListObjectsQuery,
                _ headers: AmazonS3Contracts1.Request.ListObjectsHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListObjectsHeaders, Amazon.S3.ListObjectsOutput>
            func createBucket(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.CreateBucketHeaders,
                _ request: Amazon.S3.CreateBucketConfiguration?
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.CreateBucketHeaders, HTTP.Reply.Nothing>
            func deleteBucket(bucket: String, _ headers: AmazonS3Contracts1.Request.DeleteBucketHeaders) async throws(Amazon.S3.Failure)
            func headBucket(
                bucket: String,
                _ headers: AmazonS3Contracts1.Request.HeadBucketHeaders
            ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.HeadBucketHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension AmazonS3Contracts.API: HTTP.Interface {}

extension AmazonS3Contracts.API.AbortMultipartUpload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("x-id", "AbortMultipartUpload")
        HTTP.Query.form(AmazonS3Contracts1.Request.AbortMultipartUploadQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.AbortMultipartUploadHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.AbortMultipartUploadHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.AbortMultipartUploadHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.CopyObject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("x-id", "CopyObject")
        HTTP.Header.record(AmazonS3Contracts1.Request.CopyObjectHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.CopyObjectHeaders>, HTTP.Reply.XML<Amazon.S3.CopyObjectResult>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.CopyObjectHeaders.self),
                HTTP.Reply.XML(Amazon.S3.CopyObjectResult.markup, as: XML.Tag("CopyObjectResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension AmazonS3Contracts.API.GetBucketMetadataConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("metadataConfiguration", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketMetadataConfigurationHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.GetBucketMetadataConfigurationResult>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.S3.GetBucketMetadataConfigurationResult.markup, as: XML.Tag("GetBucketMetadataConfigurationResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.CreateBucketMetadataConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("WriteGetObjectResponse")
        \.bucket
        HTTP.Query.Pair("metadataConfiguration", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.CreateBucketMetadataConfiguration.markup, as: XML.Tag("MetadataConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.DeleteBucketMetadataConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("metadataConfiguration", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketMetadataConfigurationHeaders.self)
    }
}

extension AmazonS3Contracts.API.GetBucketMetadataTableConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("metadataTable", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketMetadataTableConfigurationHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.GetBucketMetadataTableConfigurationResult>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.S3.GetBucketMetadataTableConfigurationResult.markup, as: XML.Tag("GetBucketMetadataTableConfigurationResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.CreateBucketMetadataTableConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("WriteGetObjectResponse")
        \.bucket
        HTTP.Query.Pair("metadataTable", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders.self)
        HTTP.Body.Coded(
            HTTP.Body.XML(AmazonS3Contracts1.Request.CreateBucketMetadataTableConfiguration.markup, as: XML.Tag("MetadataTableConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
        )
    }
}

extension AmazonS3Contracts.API.DeleteBucketMetadataTableConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("metadataTable", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketMetadataTableConfigurationHeaders.self)
    }
}

extension AmazonS3Contracts.API.CreateMultipartUpload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("uploads", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders>, HTTP.Reply.XML<Amazon.S3.CreateMultipartUploadOutput>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.self),
                HTTP.Reply.XML(Amazon.S3.CreateMultipartUploadOutput.markup, as: XML.Tag("InitiateMultipartUploadResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.CreateSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("session", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.CreateSessionHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.CreateSessionHeaders>, HTTP.Reply.XML<Amazon.S3.CreateSessionOutput>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.CreateSessionHeaders.self),
                HTTP.Reply.XML(Amazon.S3.CreateSessionOutput.markup, as: XML.Tag("CreateSessionResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.PutBucketAnalyticsConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("analytics", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.PutBucketAnalyticsConfigurationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketAnalyticsConfigurationHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketAnalyticsConfiguration.markup, as: XML.Tag("AnalyticsConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.DeleteBucketAnalyticsConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("analytics", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.DeleteBucketAnalyticsConfigurationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketAnalyticsConfigurationHeaders.self)
    }
}

extension AmazonS3Contracts.API.GetBucketCors: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("cors", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketCorsHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.GetBucketCorsOutput>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.GetBucketCorsOutput.markup, as: XML.Tag("CORSConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutBucketCors: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("cors", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketCorsHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketCors.markup, as: XML.Tag("CORSConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.DeleteBucketCors: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("cors", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketCorsHeaders.self)
    }
}

extension AmazonS3Contracts.API.GetBucketEncryption: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("encryption", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketEncryptionHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.ServerSideEncryptionConfiguration>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.S3.ServerSideEncryptionConfiguration.markup, as: XML.Tag("ServerSideEncryptionConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.PutBucketEncryption: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("encryption", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketEncryptionHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketEncryption.markup, as: XML.Tag("ServerSideEncryptionConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.DeleteBucketEncryption: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("encryption", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketEncryptionHeaders.self)
    }
}

extension AmazonS3Contracts.API.PutBucketIntelligentTieringConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("intelligent-tiering", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfigurationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfigurationHeaders.self)
        HTTP.Body.Coded(
            HTTP.Body.XML(
                AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfiguration.markup,
                as: XML.Tag("IntelligentTieringConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")
            )
        )
    }
}

extension AmazonS3Contracts.API.DeleteBucketIntelligentTieringConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("intelligent-tiering", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.DeleteBucketIntelligentTieringConfigurationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketIntelligentTieringConfigurationHeaders.self)
    }
}

extension AmazonS3Contracts.API.PutBucketInventoryConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("inventory", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.PutBucketInventoryConfigurationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketInventoryConfigurationHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketInventoryConfiguration.markup, as: XML.Tag("InventoryConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.DeleteBucketInventoryConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("inventory", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.DeleteBucketInventoryConfigurationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketInventoryConfigurationHeaders.self)
    }
}

extension AmazonS3Contracts.API.GetBucketLifecycleConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("lifecycle", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketLifecycleConfigurationHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders>,
                HTTP.Reply.XML<Amazon.S3.GetBucketLifecycleConfigurationOutput>
            >,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders.self),
                HTTP.Reply.XML(Amazon.S3.GetBucketLifecycleConfigurationOutput.markup, as: XML.Tag("LifecycleConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.PutBucketLifecycleConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("lifecycle", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.self)
        HTTP.Body.Optional(HTTP.Body.Coded(HTTP.Body.XML(Amazon.S3.BucketLifecycleConfiguration.markup, as: XML.Tag("LifecycleConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))))
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.DeleteBucketLifecycle: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("lifecycle", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketLifecycleHeaders.self)
    }
}

extension AmazonS3Contracts.API.PutBucketMetricsConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("metrics", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.PutBucketMetricsConfigurationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketMetricsConfigurationHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketMetricsConfiguration.markup, as: XML.Tag("MetricsConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.DeleteBucketMetricsConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("metrics", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.DeleteBucketMetricsConfigurationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketMetricsConfigurationHeaders.self)
    }
}

extension AmazonS3Contracts.API.GetBucketOwnershipControls: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("ownershipControls", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketOwnershipControlsHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.OwnershipControls>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.OwnershipControls.markup, as: XML.Tag("OwnershipControls", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutBucketOwnershipControls: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("ownershipControls", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketOwnershipControls.markup, as: XML.Tag("OwnershipControls", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.DeleteBucketOwnershipControls: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("ownershipControls", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketOwnershipControlsHeaders.self)
    }
}

extension AmazonS3Contracts.API.GetBucketPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("policy", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketPolicyHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutBucketPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("policy", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketPolicyHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Text())
    }
}

extension AmazonS3Contracts.API.DeleteBucketPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("policy", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketPolicyHeaders.self)
    }
}

extension AmazonS3Contracts.API.GetBucketReplication: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("replication", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketReplicationHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.ReplicationConfiguration>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.ReplicationConfiguration.markup, as: XML.Tag("ReplicationConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutBucketReplication: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("replication", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketReplicationHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketReplication.markup, as: XML.Tag("ReplicationConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.DeleteBucketReplication: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("replication", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketReplicationHeaders.self)
    }
}

extension AmazonS3Contracts.API.GetBucketTagging: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("tagging", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketTaggingHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.GetBucketTaggingOutput>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.GetBucketTaggingOutput.markup, as: XML.Tag("Tagging", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutBucketTagging: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("tagging", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketTaggingHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketTagging.markup, as: XML.Tag("Tagging", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.DeleteBucketTagging: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("tagging", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketTaggingHeaders.self)
    }
}

extension AmazonS3Contracts.API.GetBucketWebsite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("website", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketWebsiteHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.GetBucketWebsiteOutput>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.GetBucketWebsiteOutput.markup, as: XML.Tag("WebsiteConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutBucketWebsite: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("website", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketWebsiteHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketWebsite.markup, as: XML.Tag("WebsiteConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.DeleteBucketWebsite: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("website", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketWebsiteHeaders.self)
    }
}

extension AmazonS3Contracts.API.DeleteObject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("x-id", "DeleteObject")
        HTTP.Query.form(AmazonS3Contracts1.Request.DeleteObjectQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteObjectHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.DeleteObjectHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.DeleteObjectHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutObjectAnnotation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("annotation", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.PutObjectAnnotationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.PutObjectAnnotationHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders>, HTTP.Reply.XML<Amazon.S3.PutObjectAnnotationOutput>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.self),
                HTTP.Reply.XML(Amazon.S3.PutObjectAnnotationOutput.markup, as: XML.Tag("PutObjectAnnotationOutput", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.DeleteObjectAnnotation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("annotation", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.DeleteObjectAnnotationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteObjectAnnotationHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.DeleteObjectAnnotationHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.DeleteObjectAnnotationHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.GetObjectTagging: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("tagging", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.GetObjectTaggingQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.GetObjectTaggingHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.GetObjectTaggingHeaders>, HTTP.Reply.XML<Amazon.S3.GetObjectTaggingOutput>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.GetObjectTaggingHeaders.self),
                HTTP.Reply.XML(Amazon.S3.GetObjectTaggingOutput.markup, as: XML.Tag("Tagging", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.PutObjectTagging: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("tagging", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.PutObjectTaggingQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.PutObjectTaggingHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutObjectTagging.markup, as: XML.Tag("Tagging", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.PutObjectTaggingHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.PutObjectTaggingHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.DeleteObjectTagging: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("tagging", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.DeleteObjectTaggingQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteObjectTaggingHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.DeleteObjectTaggingHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.DeleteObjectTaggingHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.DeleteObjects: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("WriteGetObjectResponse")
        \.bucket
        HTTP.Query.Pair("delete", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteObjectsHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.DeleteObjects.markup, as: XML.Tag("Delete", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.DeleteObjectsHeaders>, HTTP.Reply.XML<Amazon.S3.DeleteObjectsOutput>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.DeleteObjectsHeaders.self),
                HTTP.Reply.XML(Amazon.S3.DeleteObjectsOutput.markup, as: XML.Tag("DeleteResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.GetPublicAccessBlock: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("publicAccessBlock", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetPublicAccessBlockHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.PublicAccessBlockConfiguration>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.S3.PublicAccessBlockConfiguration.markup, as: XML.Tag("PublicAccessBlockConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.PutPublicAccessBlock: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("publicAccessBlock", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutPublicAccessBlock.markup, as: XML.Tag("PublicAccessBlockConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.DeletePublicAccessBlock: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Query.Pair("publicAccessBlock", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.DeletePublicAccessBlockHeaders.self)
    }
}

extension AmazonS3Contracts.API.GetBucketAbac: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("abac", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketAbacHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.AbacStatus>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.AbacStatus.markup, as: XML.Tag("AbacStatus", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutBucketAbac: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("abac", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketAbacHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketAbac.markup, as: XML.Tag("AbacStatus", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.GetBucketAccelerateConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("accelerate", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketAccelerateConfigurationHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.GetBucketAccelerateConfigurationHeaders>,
                HTTP.Reply.XML<Amazon.S3.GetBucketAccelerateConfigurationOutput>
            >,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.GetBucketAccelerateConfigurationHeaders.self),
                HTTP.Reply.XML(Amazon.S3.GetBucketAccelerateConfigurationOutput.markup, as: XML.Tag("AccelerateConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.PutBucketAccelerateConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("accelerate", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketAccelerateConfiguration.markup, as: XML.Tag("AccelerateConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.GetBucketAcl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("acl", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketAclHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.GetBucketAclOutput>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.GetBucketAclOutput.markup, as: XML.Tag("AccessControlPolicy", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutBucketAcl: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("acl", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketAclHeaders.self)
        HTTP.Body.Optional(HTTP.Body.Coded(HTTP.Body.XML(Amazon.S3.AccessControlPolicy.markup, as: XML.Tag("AccessControlPolicy", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))))
    }
}

extension AmazonS3Contracts.API.GetBucketAnalyticsConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("analytics", "")
        HTTP.Query.Pair("x-id", "GetBucketAnalyticsConfiguration")
        HTTP.Query.form(AmazonS3Contracts1.Request.GetBucketAnalyticsConfigurationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketAnalyticsConfigurationHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.AnalyticsConfiguration>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.AnalyticsConfiguration.markup, as: XML.Tag("AnalyticsConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.GetBucketDefaultStorageClass: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("default-storage-class", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketDefaultStorageClassHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.DefaultStorageClassConfiguration>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.S3.DefaultStorageClassConfiguration.markup, as: XML.Tag("DefaultStorageClassConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.PutBucketDefaultStorageClass: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("default-storage-class", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders.self)
        HTTP.Body.Coded(
            HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketDefaultStorageClass.markup, as: XML.Tag("DefaultStorageClassConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
        )
    }
}

extension AmazonS3Contracts.API.GetBucketIntelligentTieringConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("intelligent-tiering", "")
        HTTP.Query.Pair("x-id", "GetBucketIntelligentTieringConfiguration")
        HTTP.Query.form(AmazonS3Contracts1.Request.GetBucketIntelligentTieringConfigurationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketIntelligentTieringConfigurationHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.IntelligentTieringConfiguration>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.S3.IntelligentTieringConfiguration.markup, as: XML.Tag("IntelligentTieringConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.GetBucketInventoryConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("inventory", "")
        HTTP.Query.Pair("x-id", "GetBucketInventoryConfiguration")
        HTTP.Query.form(AmazonS3Contracts1.Request.GetBucketInventoryConfigurationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketInventoryConfigurationHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.InventoryConfiguration>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.InventoryConfiguration.markup, as: XML.Tag("InventoryConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.GetBucketLocation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("location", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketLocationHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<AmazonS3Contracts.API.Reply.GetBucketLocation>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(AmazonS3Contracts.API.Reply.GetBucketLocation.markup, as: XML.Tag("LocationConstraint", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.GetBucketLogging: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("logging", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketLoggingHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.GetBucketLoggingOutput>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.GetBucketLoggingOutput.markup, as: XML.Tag("BucketLoggingStatus", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutBucketLogging: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("logging", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketLoggingHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketLogging.markup, as: XML.Tag("BucketLoggingStatus", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.GetBucketMetricsConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("metrics", "")
        HTTP.Query.Pair("x-id", "GetBucketMetricsConfiguration")
        HTTP.Query.form(AmazonS3Contracts1.Request.GetBucketMetricsConfigurationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketMetricsConfigurationHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.MetricsConfiguration>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.MetricsConfiguration.markup, as: XML.Tag("MetricsConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.GetBucketNotificationConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("notification", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketNotificationConfigurationHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.NotificationConfiguration>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.NotificationConfiguration.markup, as: XML.Tag("NotificationConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutBucketNotificationConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("notification", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketNotificationConfigurationHeaders.self)
        HTTP.Body.Coded(
            HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketNotificationConfiguration.markup, as: XML.Tag("NotificationConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
        )
    }
}

extension AmazonS3Contracts.API.GetBucketPolicyStatus: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("policyStatus", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketPolicyStatusHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.PolicyStatus>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.PolicyStatus.markup, as: XML.Tag("PolicyStatus", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.GetBucketRequestPayment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("requestPayment", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketRequestPaymentHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.GetBucketRequestPaymentOutput>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.S3.GetBucketRequestPaymentOutput.markup, as: XML.Tag("RequestPaymentConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.PutBucketRequestPayment: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("requestPayment", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketRequestPayment.markup, as: XML.Tag("RequestPaymentConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.GetBucketVersioning: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("versioning", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetBucketVersioningHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.GetBucketVersioningOutput>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.GetBucketVersioningOutput.markup, as: XML.Tag("VersioningConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutBucketVersioning: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("versioning", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutBucketVersioningHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.PutBucketVersioning.markup, as: XML.Tag("VersioningConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }
}

extension AmazonS3Contracts.API.GetObject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("x-id", "GetObject")
        HTTP.Query.form(AmazonS3Contracts1.Request.GetObjectQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.GetObjectHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.GetObjectHeaders>, HTTP.Reply.Octets>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.GetObjectHeaders.self), HTTP.Reply.Octets()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.GetObjectAcl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("acl", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.GetObjectAclQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.GetObjectAclHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.GetObjectAclHeaders>, HTTP.Reply.XML<Amazon.S3.GetObjectAclOutput>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.GetObjectAclHeaders.self),
                HTTP.Reply.XML(Amazon.S3.GetObjectAclOutput.markup, as: XML.Tag("AccessControlPolicy", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.PutObjectAcl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("acl", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.PutObjectAclQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.PutObjectAclHeaders.self)
        HTTP.Body.Optional(HTTP.Body.Coded(HTTP.Body.XML(Amazon.S3.AccessControlPolicy.markup, as: XML.Tag("AccessControlPolicy", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.PutObjectAclHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.PutObjectAclHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.GetObjectAnnotation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("annotation", "")
        HTTP.Query.Pair("x-id", "GetObjectAnnotation")
        HTTP.Query.form(AmazonS3Contracts1.Request.GetObjectAnnotationQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.GetObjectAnnotationHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders>, HTTP.Reply.Octets>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.self), HTTP.Reply.Octets()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.GetObjectAttributes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("attributes", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.GetObjectAttributesQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.GetObjectAttributesHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.GetObjectAttributesHeaders>, HTTP.Reply.XML<Amazon.S3.GetObjectAttributesOutput>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.GetObjectAttributesHeaders.self),
                HTTP.Reply.XML(Amazon.S3.GetObjectAttributesOutput.markup, as: XML.Tag("GetObjectAttributesResponse", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.GetObjectLegalHold: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("legal-hold", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.GetObjectLegalHoldQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.GetObjectLegalHoldHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.ObjectLockLegalHold>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.ObjectLockLegalHold.markup, as: XML.Tag("LegalHold", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutObjectLegalHold: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("legal-hold", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.PutObjectLegalHoldQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders.self)
        HTTP.Body.Optional(HTTP.Body.Coded(HTTP.Body.XML(Amazon.S3.ObjectLockLegalHold.markup, as: XML.Tag("LegalHold", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))))
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.PutObjectLegalHoldHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.PutObjectLegalHoldHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.GetObjectLockConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("object-lock", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetObjectLockConfigurationHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.ObjectLockConfiguration>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.ObjectLockConfiguration.markup, as: XML.Tag("ObjectLockConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutObjectLockConfiguration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("object-lock", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutObjectLockConfigurationHeaders.self)
        HTTP.Body.Optional(HTTP.Body.Coded(HTTP.Body.XML(Amazon.S3.ObjectLockConfiguration.markup, as: XML.Tag("ObjectLockConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))))
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.PutObjectLockConfigurationHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.PutObjectLockConfigurationHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.GetObjectRetention: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("retention", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.GetObjectRetentionQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.GetObjectRetentionHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.ObjectLockRetention>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.ObjectLockRetention.markup, as: XML.Tag("Retention", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.PutObjectRetention: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("retention", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.PutObjectRetentionQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.PutObjectRetentionHeaders.self)
        HTTP.Body.Optional(HTTP.Body.Coded(HTTP.Body.XML(Amazon.S3.ObjectLockRetention.markup, as: XML.Tag("Retention", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))))
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.PutObjectRetentionHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.PutObjectRetentionHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.GetObjectTorrent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("torrent", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.GetObjectTorrentHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.GetObjectTorrentHeaders>, HTTP.Reply.Octets>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.GetObjectTorrentHeaders.self), HTTP.Reply.Octets()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.GetPart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("part", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.GetPartQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.GetPartHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.GetPartHeaders>, HTTP.Reply.Octets>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.GetPartHeaders.self), HTTP.Reply.Octets()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.ListBucketAnalyticsConfigurations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("analytics", "")
        HTTP.Query.Pair("x-id", "ListBucketAnalyticsConfigurations")
        HTTP.Query.form(AmazonS3Contracts1.Request.ListBucketAnalyticsConfigurationsQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.ListBucketAnalyticsConfigurationsHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.ListBucketAnalyticsConfigurationsOutput>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.S3.ListBucketAnalyticsConfigurationsOutput.markup, as: XML.Tag("ListBucketAnalyticsConfigurationResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.ListBucketIntelligentTieringConfigurations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("intelligent-tiering", "")
        HTTP.Query.Pair("x-id", "ListBucketIntelligentTieringConfigurations")
        HTTP.Query.form(AmazonS3Contracts1.Request.ListBucketIntelligentTieringConfigurationsQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.ListBucketIntelligentTieringConfigurationsHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.ListBucketIntelligentTieringConfigurationsOutput>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(
                Amazon.S3.ListBucketIntelligentTieringConfigurationsOutput.markup,
                as: XML.Tag("ListBucketIntelligentTieringConfigurationsOutput", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.ListBucketInventoryConfigurations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("inventory", "")
        HTTP.Query.Pair("x-id", "ListBucketInventoryConfigurations")
        HTTP.Query.form(AmazonS3Contracts1.Request.ListBucketInventoryConfigurationsQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.ListBucketInventoryConfigurationsHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.ListBucketInventoryConfigurationsOutput>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.S3.ListBucketInventoryConfigurationsOutput.markup, as: XML.Tag("ListInventoryConfigurationsResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.ListBucketMetricsConfigurations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("metrics", "")
        HTTP.Query.Pair("x-id", "ListBucketMetricsConfigurations")
        HTTP.Query.form(AmazonS3Contracts1.Request.ListBucketMetricsConfigurationsQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.ListBucketMetricsConfigurationsHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.ListBucketMetricsConfigurationsOutput>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.S3.ListBucketMetricsConfigurationsOutput.markup, as: XML.Tag("ListMetricsConfigurationsResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.ListBuckets: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Query.Pair("x-id", "ListBuckets")
        HTTP.Query.form(AmazonS3Contracts1.Request.ListBucketsQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.ListBucketsOutput>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.XML(Amazon.S3.ListBucketsOutput.markup, as: XML.Tag("ListAllMyBucketsResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.ListDirectoryBuckets: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Query.Pair("x-id", "ListDirectoryBuckets")
        HTTP.Query.form(AmazonS3Contracts1.Request.ListDirectoryBucketsQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.XML<Amazon.S3.ListDirectoryBucketsOutput>, Amazon.S3.Failure.Refusal> {
        .init(
            HTTP.Reply.XML(Amazon.S3.ListDirectoryBucketsOutput.markup, as: XML.Tag("ListAllMyDirectoryBucketsResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.ListMultipartUploads: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("uploads", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.ListMultipartUploadsQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.ListMultipartUploadsHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.ListMultipartUploadsHeaders>, HTTP.Reply.XML<Amazon.S3.ListMultipartUploadsOutput>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.ListMultipartUploadsHeaders.self),
                HTTP.Reply.XML(Amazon.S3.ListMultipartUploadsOutput.markup, as: XML.Tag("ListMultipartUploadsResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.ListObjectAnnotations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("annotation", "")
        HTTP.Query.Pair("x-id", "ListObjectAnnotations")
        HTTP.Query.form(AmazonS3Contracts1.Request.ListObjectAnnotationsQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.ListObjectAnnotationsHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.ListObjectAnnotationsHeaders>, HTTP.Reply.XML<Amazon.S3.ListObjectAnnotationsOutput>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.ListObjectAnnotationsHeaders.self),
                HTTP.Reply.XML(Amazon.S3.ListObjectAnnotationsOutput.markup, as: XML.Tag("ListObjectAnnotationsOutput", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.ListObjectVersions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("versions", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.ListObjectVersionsQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.ListObjectVersionsHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.ListObjectVersionsHeaders>, HTTP.Reply.XML<Amazon.S3.ListObjectVersionsOutput>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.ListObjectVersionsHeaders.self),
                HTTP.Reply.XML(Amazon.S3.ListObjectVersionsOutput.markup, as: XML.Tag("ListVersionsResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.ListObjectsV2: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.Pair("list-type", "2")
        HTTP.Query.form(AmazonS3Contracts1.Request.ListObjectsV2Query.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.ListObjectsV2Headers.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.ListObjectsV2Headers>, HTTP.Reply.XML<Amazon.S3.ListObjectsV2Output>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.ListObjectsV2Headers.self),
                HTTP.Reply.XML(Amazon.S3.ListObjectsV2Output.markup, as: XML.Tag("ListBucketResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.ListParts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("x-id", "ListParts")
        HTTP.Query.form(AmazonS3Contracts1.Request.ListPartsQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.ListPartsHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.ListPartsHeaders>, HTTP.Reply.XML<Amazon.S3.ListPartsOutput>>, Amazon.S3.Failure.Refusal>
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.ListPartsHeaders.self),
                HTTP.Reply.XML(Amazon.S3.ListPartsOutput.markup, as: XML.Tag("ListPartsResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.PutObject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("x-id", "PutObject")
        HTTP.Header.record(AmazonS3Contracts1.Request.PutObjectHeaders.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.PutObjectHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.PutObjectHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.RenameObject: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("renameObject", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.RenameObjectHeaders.self)
    }
}

extension AmazonS3Contracts.API.RestoreObject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("restore", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.RestoreObjectQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.RestoreObjectHeaders.self)
        HTTP.Body.Optional(HTTP.Body.Coded(HTTP.Body.XML(Amazon.S3.RestoreRequest.markup, as: XML.Tag("RestoreRequest", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))))
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.RestoreObjectHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.RestoreObjectHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.SelectObjectContent: HTTP.Streaming {
    public typealias Part = Amazon.S3.SelectObjectContentEventStream

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("select", "")
        HTTP.Query.Pair("select-type", "2")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.amazon.eventstream"))
        HTTP.Header.record(AmazonS3Contracts1.Request.SelectObjectContentHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(AmazonS3Contracts1.Request.SelectObjectContent.markup, as: XML.Tag("SelectObjectContentRequest", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }

    public static var stream: HTTP.Reply.Stream {
        .init(.messages(["Records": .init(payload: .bytes("Payload")), "Stats": .init(payload: .value("Stats")), "Progress": .init(payload: .value("Progress"))]), end: .part("event", ["End"]))
    }

    public static var parts: HTTP.Reply.Stream.Parts<Part> { .markup(Part.markup) }
}

extension AmazonS3Contracts.API.UpdateBucketMetadataAnnotationTableConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("metadataAnnotationTable", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders.self)
        HTTP.Body.Coded(
            HTTP.Body.XML(
                AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfiguration.markup,
                as: XML.Tag("AnnotationTableConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")
            )
        )
    }
}

extension AmazonS3Contracts.API.UpdateBucketMetadataInventoryTableConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("metadataInventoryTable", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders.self)
        HTTP.Body.Coded(
            HTTP.Body.XML(
                AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfiguration.markup,
                as: XML.Tag("InventoryTableConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")
            )
        )
    }
}

extension AmazonS3Contracts.API.UpdateBucketMetadataJournalTableConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Query.Pair("metadataJournalTable", "")
        HTTP.Header.record(AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders.self)
        HTTP.Body.Coded(
            HTTP.Body.XML(
                AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfiguration.markup,
                as: XML.Tag("JournalTableConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")
            )
        )
    }
}

extension AmazonS3Contracts.API.UpdateObjectEncryption: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("encryption", "")
        HTTP.Query.form(AmazonS3Contracts1.Request.UpdateObjectEncryptionQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.UpdateObjectEncryptionHeaders.self)
        HTTP.Body.Coded(HTTP.Body.XML(Amazon.S3.ObjectEncryption.markup, as: XML.Tag("ObjectEncryption", namespace: "http://s3.amazonaws.com/doc/2006-03-01/")))
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.UpdateObjectEncryptionHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.UpdateObjectEncryptionHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.UploadPart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("x-id", "UploadPart")
        HTTP.Query.form(AmazonS3Contracts1.Request.UploadPartQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.UploadPartHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.UploadPartHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.UploadPartHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.UploadPartCopy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.Pair("x-id", "UploadPartCopy")
        HTTP.Query.form(AmazonS3Contracts1.Request.UploadPartCopyQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.UploadPartCopyHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.UploadPartCopyHeaders>, HTTP.Reply.XML<Amazon.S3.CopyPartResult>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.UploadPartCopyHeaders.self),
                HTTP.Reply.XML(Amazon.S3.CopyPartResult.markup, as: XML.Tag("CopyPartResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension AmazonS3Contracts.API.CompleteMultipartUpload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(AmazonS3Contracts1.Request.CompleteMultipartUploadQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders.self)
        HTTP.Body.Optional(HTTP.Body.Coded(HTTP.Body.XML(Amazon.S3.CompletedMultipartUpload.markup, as: XML.Tag("CompleteMultipartUpload", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))))
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders>, HTTP.Reply.XML<Amazon.S3.CompleteMultipartUploadOutput>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders.self),
                HTTP.Reply.XML(Amazon.S3.CompleteMultipartUploadOutput.markup, as: XML.Tag("CompleteMultipartUploadResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension AmazonS3Contracts.API.HeadObject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        \.bucket
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(AmazonS3Contracts1.Request.HeadObjectQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.HeadObjectHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.HeadObjectHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.HeadObjectHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.ListObjects: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        \.bucket
        HTTP.Query.form(AmazonS3Contracts1.Request.ListObjectsQuery.self)
        HTTP.Header.record(AmazonS3Contracts1.Request.ListObjectsHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.ListObjectsHeaders>, HTTP.Reply.XML<Amazon.S3.ListObjectsOutput>>,
            Amazon.S3.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonS3Contracts.API.Reply.ListObjectsHeaders.self),
                HTTP.Reply.XML(Amazon.S3.ListObjectsOutput.markup, as: XML.Tag("ListBucketResult", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))
            ),
            or: Amazon.S3.Failure.refusal
        )
    }
}

extension AmazonS3Contracts.API.CreateBucket: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        \.bucket
        HTTP.Header.record(AmazonS3Contracts1.Request.CreateBucketHeaders.self)
        HTTP.Body.Optional(HTTP.Body.Coded(HTTP.Body.XML(Amazon.S3.CreateBucketConfiguration.markup, as: XML.Tag("CreateBucketConfiguration", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"))))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.CreateBucketHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.CreateBucketHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API.DeleteBucket: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        \.bucket
        HTTP.Header.record(AmazonS3Contracts1.Request.DeleteBucketHeaders.self)
    }
}

extension AmazonS3Contracts.API.HeadBucket: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        \.bucket
        HTTP.Header.record(AmazonS3Contracts1.Request.HeadBucketHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AmazonS3Contracts.API.Reply.HeadBucketHeaders>, HTTP.Reply.Nothing>, Amazon.S3.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AmazonS3Contracts.API.Reply.HeadBucketHeaders.self), HTTP.Reply.Nothing()), or: Amazon.S3.Failure.refusal)
    }
}

extension AmazonS3Contracts.API {
    public enum Reply {}
}

extension AmazonS3Contracts.API.Reply {
    public struct AbortMultipartUploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?
        public var versionId: String?

        public init(requestCharged: String? = nil, versionId: String? = nil) {
            self.requestCharged = requestCharged
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct CopyObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expiration: String?
        public var copySourceVersionId: String?
        public var versionId: String?
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.CopyObjectHeaders.Values.ServerSideEncryption?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKeyMd5: String?
        public var sseKmsKeyId: String?
        public var sseKmsEncryptionContext: String?
        public var bucketKeyEnabled: Bool?
        public var requestCharged: String?

        public init(
            expiration: String? = nil,
            copySourceVersionId: String? = nil,
            versionId: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.CopyObjectHeaders.Values.ServerSideEncryption? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            sseKmsEncryptionContext: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            requestCharged: String? = nil
        ) {
            self.expiration = expiration
            self.copySourceVersionId = copySourceVersionId
            self.versionId = versionId
            self.serverSideEncryption = serverSideEncryption
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct CreateMultipartUploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var abortDate: String?
        public var abortRuleId: String?
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ServerSideEncryption?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKeyMd5: String?
        public var sseKmsKeyId: String?
        public var sseKmsEncryptionContext: String?
        public var bucketKeyEnabled: Bool?
        public var requestCharged: String?
        public var checksumAlgorithm: AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ChecksumAlgorithm?
        public var checksumType: AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ChecksumType?
        public var versionId: String?

        public init(
            abortDate: String? = nil,
            abortRuleId: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ServerSideEncryption? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            sseKmsEncryptionContext: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            requestCharged: String? = nil,
            checksumAlgorithm: AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ChecksumAlgorithm? = nil,
            checksumType: AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ChecksumType? = nil,
            versionId: String? = nil
        ) {
            self.abortDate = abortDate
            self.abortRuleId = abortRuleId
            self.serverSideEncryption = serverSideEncryption
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestCharged = requestCharged
            self.checksumAlgorithm = checksumAlgorithm
            self.checksumType = checksumType
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct CreateSessionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.CreateSessionHeaders.Values.ServerSideEncryption?
        public var sseKmsKeyId: String?
        public var sseKmsEncryptionContext: String?
        public var bucketKeyEnabled: Bool?

        public init(
            serverSideEncryption: AmazonS3Contracts.API.Reply.CreateSessionHeaders.Values.ServerSideEncryption? = nil,
            sseKmsKeyId: String? = nil,
            sseKmsEncryptionContext: String? = nil,
            bucketKeyEnabled: Bool? = nil
        ) {
            self.serverSideEncryption = serverSideEncryption
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct GetBucketLifecycleConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var transitionDefaultMinimumObjectSize: AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize?

        public init(transitionDefaultMinimumObjectSize: AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize? = nil) {
            self.transitionDefaultMinimumObjectSize = transitionDefaultMinimumObjectSize
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct PutBucketLifecycleConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var transitionDefaultMinimumObjectSize: AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize?

        public init(transitionDefaultMinimumObjectSize: AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize? = nil) {
            self.transitionDefaultMinimumObjectSize = transitionDefaultMinimumObjectSize
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct DeleteObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var deleteMarker: Bool?
        public var versionId: String?
        public var requestCharged: String?

        public init(deleteMarker: Bool? = nil, versionId: String? = nil, requestCharged: String? = nil) {
            self.deleteMarker = deleteMarker
            self.versionId = versionId
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct PutObjectAnnotationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var objectVersionId: String?
        public var eTag: String?
        public var checksumCrc32: String?
        public var checksumCrc32c: String?
        public var checksumCrc64nvme: String?
        public var checksumSha1: String?
        public var checksumSha256: String?
        public var checksumSha512: String?
        public var checksumMd5: String?
        public var checksumXxhash64: String?
        public var checksumXxhash3: String?
        public var checksumXxhash128: String?
        public var checksumType: AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values.ChecksumType?
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values.ServerSideEncryption?
        public var requestCharged: String?

        public init(
            objectVersionId: String? = nil,
            eTag: String? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            checksumType: AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values.ChecksumType? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values.ServerSideEncryption? = nil,
            requestCharged: String? = nil
        ) {
            self.objectVersionId = objectVersionId
            self.eTag = eTag
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.checksumType = checksumType
            self.serverSideEncryption = serverSideEncryption
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct DeleteObjectAnnotationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var objectVersionId: String?
        public var requestCharged: String?

        public init(objectVersionId: String? = nil, requestCharged: String? = nil) {
            self.objectVersionId = objectVersionId
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct GetObjectTaggingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct PutObjectTaggingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct DeleteObjectTaggingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct DeleteObjectsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct GetBucketAccelerateConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public enum GetBucketLocation: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case afSouthminusOne
        case apEastminusOne
        case apEast2
        case apNortheastminusOne
        case apNortheast2
        case apNortheast3
        case apSouthminusOne
        case apSouth2
        case apSoutheastminusOne
        case apSoutheast2
        case apSoutheast3
        case apSoutheast4
        case apSoutheast5
        case apSoutheast6
        case apSoutheast7
        case caCentralminusOne
        case caWestminusOne
        case cnNorthminusOne
        case cnNorthwestminusOne
        case eu
        case euCentralminusOne
        case euCentral2
        case euNorthminusOne
        case euSouthminusOne
        case euSouth2
        case euWestminusOne
        case euWest2
        case euWest3
        case ilCentralminusOne
        case meCentralminusOne
        case meSouthminusOne
        case mxCentralminusOne
        case saEastminusOne
        case usEast2
        case usGovEastminusOne
        case usGovWestminusOne
        case usWestminusOne
        case usWest2
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct GetObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var deleteMarker: Bool?
        public var acceptRanges: String?
        public var expiration: String?
        public var restore: String?
        public var lastModified: String?
        public var contentLength: Int64?
        public var eTag: String?
        public var checksumCrc32: String?
        public var checksumCrc32c: String?
        public var checksumCrc64nvme: String?
        public var checksumSha1: String?
        public var checksumSha256: String?
        public var checksumSha512: String?
        public var checksumMd5: String?
        public var checksumXxhash64: String?
        public var checksumXxhash3: String?
        public var checksumXxhash128: String?
        public var checksumType: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ChecksumType?
        public var missingMeta: Int32?
        public var versionId: String?
        public var cacheControl: String?
        public var contentDisposition: String?
        public var contentEncoding: String?
        public var contentLanguage: String?
        public var contentRange: String?
        public var expires: String?
        public var websiteRedirectLocation: String?
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ServerSideEncryption?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKeyMd5: String?
        public var sseKmsKeyId: String?
        public var bucketKeyEnabled: Bool?
        public var storageClass: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.StorageClass?
        public var requestCharged: String?
        public var replicationStatus: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ReplicationStatus?
        public var partsCount: Int32?
        public var tagCount: Int32?
        public var objectLockMode: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockMode?
        public var objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var objectLockLegalHoldStatus: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockLegalHoldStatus?
        public var objectLockEventHold: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockEventHold?
        public var objectLockEventHoldDurationDays: Int32?
        public var objectLockEventHoldDurationYears: Int32?
        public var contentType: String?
        public var metadata: [String: String]

        public init(
            deleteMarker: Bool? = nil,
            acceptRanges: String? = nil,
            expiration: String? = nil,
            restore: String? = nil,
            lastModified: String? = nil,
            contentLength: Int64? = nil,
            eTag: String? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            checksumType: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ChecksumType? = nil,
            missingMeta: Int32? = nil,
            versionId: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentRange: String? = nil,
            expires: String? = nil,
            websiteRedirectLocation: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ServerSideEncryption? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            storageClass: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.StorageClass? = nil,
            requestCharged: String? = nil,
            replicationStatus: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ReplicationStatus? = nil,
            partsCount: Int32? = nil,
            tagCount: Int32? = nil,
            objectLockMode: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockMode? = nil,
            objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            objectLockLegalHoldStatus: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockLegalHoldStatus? = nil,
            objectLockEventHold: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockEventHold? = nil,
            objectLockEventHoldDurationDays: Int32? = nil,
            objectLockEventHoldDurationYears: Int32? = nil,
            contentType: String? = nil,
            metadata: [String: String] = [:]
        ) {
            self.deleteMarker = deleteMarker
            self.acceptRanges = acceptRanges
            self.expiration = expiration
            self.restore = restore
            self.lastModified = lastModified
            self.contentLength = contentLength
            self.eTag = eTag
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.checksumType = checksumType
            self.missingMeta = missingMeta
            self.versionId = versionId
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentRange = contentRange
            self.expires = expires
            self.websiteRedirectLocation = websiteRedirectLocation
            self.serverSideEncryption = serverSideEncryption
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.storageClass = storageClass
            self.requestCharged = requestCharged
            self.replicationStatus = replicationStatus
            self.partsCount = partsCount
            self.tagCount = tagCount
            self.objectLockMode = objectLockMode
            self.objectLockRetainUntilDate = objectLockRetainUntilDate
            self.objectLockLegalHoldStatus = objectLockLegalHoldStatus
            self.objectLockEventHold = objectLockEventHold
            self.objectLockEventHoldDurationDays = objectLockEventHoldDurationDays
            self.objectLockEventHoldDurationYears = objectLockEventHoldDurationYears
            self.contentType = contentType
            self.metadata = metadata
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct GetObjectAclHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct PutObjectAclHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct GetObjectAnnotationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var objectVersionId: String?
        public var lastModified: String?
        public var contentLength: Int64?
        public var eTag: String?
        public var checksumCrc32: String?
        public var checksumCrc32c: String?
        public var checksumCrc64nvme: String?
        public var checksumSha1: String?
        public var checksumSha256: String?
        public var checksumSha512: String?
        public var checksumMd5: String?
        public var checksumXxhash64: String?
        public var checksumXxhash3: String?
        public var checksumXxhash128: String?
        public var checksumType: AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ChecksumType?
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ServerSideEncryption?
        public var requestCharged: String?
        public var replicationStatus: AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ReplicationStatus?

        public init(
            objectVersionId: String? = nil,
            lastModified: String? = nil,
            contentLength: Int64? = nil,
            eTag: String? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            checksumType: AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ChecksumType? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ServerSideEncryption? = nil,
            requestCharged: String? = nil,
            replicationStatus: AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ReplicationStatus? = nil
        ) {
            self.objectVersionId = objectVersionId
            self.lastModified = lastModified
            self.contentLength = contentLength
            self.eTag = eTag
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.checksumType = checksumType
            self.serverSideEncryption = serverSideEncryption
            self.requestCharged = requestCharged
            self.replicationStatus = replicationStatus
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct GetObjectAttributesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var deleteMarker: Bool?
        public var lastModified: String?
        public var versionId: String?
        public var requestCharged: String?

        public init(deleteMarker: Bool? = nil, lastModified: String? = nil, versionId: String? = nil, requestCharged: String? = nil) {
            self.deleteMarker = deleteMarker
            self.lastModified = lastModified
            self.versionId = versionId
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct PutObjectLegalHoldHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct PutObjectLockConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct PutObjectRetentionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct GetObjectTorrentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct GetPartHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptRanges: String?
        public var contentLength: Int64?
        public var eTag: String?
        public var multipartUploadStatus: AmazonS3Contracts.API.Reply.GetPartHeaders.Values.MultipartUploadStatus?
        public var checksumCrc32: String?
        public var checksumCrc32c: String?
        public var checksumCrc64nvme: String?
        public var checksumSha1: String?
        public var checksumSha256: String?
        public var checksumSha512: String?
        public var checksumMd5: String?
        public var checksumXxhash64: String?
        public var checksumXxhash3: String?
        public var checksumXxhash128: String?
        public var versionId: String?
        public var contentRange: String?
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.GetPartHeaders.Values.ServerSideEncryption?
        public var sseKmsKeyId: String?
        public var bucketKeyEnabled: Bool?
        public var storageClass: AmazonS3Contracts.API.Reply.GetPartHeaders.Values.StorageClass?
        public var requestCharged: String?

        public init(
            acceptRanges: String? = nil,
            contentLength: Int64? = nil,
            eTag: String? = nil,
            multipartUploadStatus: AmazonS3Contracts.API.Reply.GetPartHeaders.Values.MultipartUploadStatus? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            versionId: String? = nil,
            contentRange: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.GetPartHeaders.Values.ServerSideEncryption? = nil,
            sseKmsKeyId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            storageClass: AmazonS3Contracts.API.Reply.GetPartHeaders.Values.StorageClass? = nil,
            requestCharged: String? = nil
        ) {
            self.acceptRanges = acceptRanges
            self.contentLength = contentLength
            self.eTag = eTag
            self.multipartUploadStatus = multipartUploadStatus
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.versionId = versionId
            self.contentRange = contentRange
            self.serverSideEncryption = serverSideEncryption
            self.sseKmsKeyId = sseKmsKeyId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.storageClass = storageClass
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct ListMultipartUploadsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct ListObjectAnnotationsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var objectVersionId: String?
        public var requestCharged: String?

        public init(objectVersionId: String? = nil, requestCharged: String? = nil) {
            self.objectVersionId = objectVersionId
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct ListObjectVersionsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct ListObjectsV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct ListPartsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var abortDate: String?
        public var abortRuleId: String?
        public var requestCharged: String?
        public var versionId: String?

        public init(abortDate: String? = nil, abortRuleId: String? = nil, requestCharged: String? = nil, versionId: String? = nil) {
            self.abortDate = abortDate
            self.abortRuleId = abortRuleId
            self.requestCharged = requestCharged
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct PutObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expiration: String?
        public var eTag: String?
        public var checksumCrc32: String?
        public var checksumCrc32c: String?
        public var checksumCrc64nvme: String?
        public var checksumSha1: String?
        public var checksumSha256: String?
        public var checksumSha512: String?
        public var checksumMd5: String?
        public var checksumXxhash64: String?
        public var checksumXxhash3: String?
        public var checksumXxhash128: String?
        public var checksumType: AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.ChecksumType?
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.ServerSideEncryption?
        public var versionId: String?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKeyMd5: String?
        public var sseKmsKeyId: String?
        public var sseKmsEncryptionContext: String?
        public var bucketKeyEnabled: Bool?
        public var size: Int64?
        public var requestCharged: String?

        public init(
            expiration: String? = nil,
            eTag: String? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            checksumType: AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.ChecksumType? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.ServerSideEncryption? = nil,
            versionId: String? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            sseKmsEncryptionContext: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            size: Int64? = nil,
            requestCharged: String? = nil
        ) {
            self.expiration = expiration
            self.eTag = eTag
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.checksumType = checksumType
            self.serverSideEncryption = serverSideEncryption
            self.versionId = versionId
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
            self.size = size
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct RestoreObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?
        public var restoreOutputPath: String?

        public init(requestCharged: String? = nil, restoreOutputPath: String? = nil) {
            self.requestCharged = requestCharged
            self.restoreOutputPath = restoreOutputPath
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct UpdateObjectEncryptionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct UploadPartHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.UploadPartHeaders.Values.ServerSideEncryption?
        public var eTag: String?
        public var checksumCrc32: String?
        public var checksumCrc32c: String?
        public var checksumCrc64nvme: String?
        public var checksumSha1: String?
        public var checksumSha256: String?
        public var checksumSha512: String?
        public var checksumMd5: String?
        public var checksumXxhash64: String?
        public var checksumXxhash3: String?
        public var checksumXxhash128: String?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKeyMd5: String?
        public var sseKmsKeyId: String?
        public var bucketKeyEnabled: Bool?
        public var requestCharged: String?
        public var versionId: String?

        public init(
            serverSideEncryption: AmazonS3Contracts.API.Reply.UploadPartHeaders.Values.ServerSideEncryption? = nil,
            eTag: String? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            requestCharged: String? = nil,
            versionId: String? = nil
        ) {
            self.serverSideEncryption = serverSideEncryption
            self.eTag = eTag
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestCharged = requestCharged
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct UploadPartCopyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var copySourceVersionId: String?
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.UploadPartCopyHeaders.Values.ServerSideEncryption?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKeyMd5: String?
        public var sseKmsKeyId: String?
        public var bucketKeyEnabled: Bool?
        public var requestCharged: String?
        public var versionId: String?

        public init(
            copySourceVersionId: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.UploadPartCopyHeaders.Values.ServerSideEncryption? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            requestCharged: String? = nil,
            versionId: String? = nil
        ) {
            self.copySourceVersionId = copySourceVersionId
            self.serverSideEncryption = serverSideEncryption
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestCharged = requestCharged
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct CompleteMultipartUploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expiration: String?
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders.Values.ServerSideEncryption?
        public var versionId: String?
        public var sseKmsKeyId: String?
        public var bucketKeyEnabled: Bool?
        public var requestCharged: String?

        public init(
            expiration: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders.Values.ServerSideEncryption? = nil,
            versionId: String? = nil,
            sseKmsKeyId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            requestCharged: String? = nil
        ) {
            self.expiration = expiration
            self.serverSideEncryption = serverSideEncryption
            self.versionId = versionId
            self.sseKmsKeyId = sseKmsKeyId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct HeadObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var deleteMarker: Bool?
        public var acceptRanges: String?
        public var expiration: String?
        public var restore: String?
        public var archiveStatus: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ArchiveStatus?
        public var lastModified: String?
        public var contentLength: Int64?
        public var checksumCrc32: String?
        public var checksumCrc32c: String?
        public var checksumCrc64nvme: String?
        public var checksumSha1: String?
        public var checksumSha256: String?
        public var checksumSha512: String?
        public var checksumMd5: String?
        public var checksumXxhash64: String?
        public var checksumXxhash3: String?
        public var checksumXxhash128: String?
        public var checksumType: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ChecksumType?
        public var eTag: String?
        public var missingMeta: Int32?
        public var versionId: String?
        public var cacheControl: String?
        public var contentDisposition: String?
        public var contentEncoding: String?
        public var contentLanguage: String?
        public var contentRange: String?
        public var expires: String?
        public var websiteRedirectLocation: String?
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ServerSideEncryption?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKeyMd5: String?
        public var sseKmsKeyId: String?
        public var bucketKeyEnabled: Bool?
        public var storageClass: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.StorageClass?
        public var requestCharged: String?
        public var replicationStatus: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ReplicationStatus?
        public var partsCount: Int32?
        public var tagCount: Int32?
        public var objectLockMode: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockMode?
        public var objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var objectLockLegalHoldStatus: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockLegalHoldStatus?
        public var objectLockEventHold: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockEventHold?
        public var objectLockEventHoldDurationDays: Int32?
        public var objectLockEventHoldDurationYears: Int32?
        public var contentType: String?
        public var metadata: [String: String]

        public init(
            deleteMarker: Bool? = nil,
            acceptRanges: String? = nil,
            expiration: String? = nil,
            restore: String? = nil,
            archiveStatus: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ArchiveStatus? = nil,
            lastModified: String? = nil,
            contentLength: Int64? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            checksumType: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ChecksumType? = nil,
            eTag: String? = nil,
            missingMeta: Int32? = nil,
            versionId: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentRange: String? = nil,
            expires: String? = nil,
            websiteRedirectLocation: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ServerSideEncryption? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            storageClass: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.StorageClass? = nil,
            requestCharged: String? = nil,
            replicationStatus: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ReplicationStatus? = nil,
            partsCount: Int32? = nil,
            tagCount: Int32? = nil,
            objectLockMode: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockMode? = nil,
            objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            objectLockLegalHoldStatus: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockLegalHoldStatus? = nil,
            objectLockEventHold: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockEventHold? = nil,
            objectLockEventHoldDurationDays: Int32? = nil,
            objectLockEventHoldDurationYears: Int32? = nil,
            contentType: String? = nil,
            metadata: [String: String] = [:]
        ) {
            self.deleteMarker = deleteMarker
            self.acceptRanges = acceptRanges
            self.expiration = expiration
            self.restore = restore
            self.archiveStatus = archiveStatus
            self.lastModified = lastModified
            self.contentLength = contentLength
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.checksumType = checksumType
            self.eTag = eTag
            self.missingMeta = missingMeta
            self.versionId = versionId
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentRange = contentRange
            self.expires = expires
            self.websiteRedirectLocation = websiteRedirectLocation
            self.serverSideEncryption = serverSideEncryption
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.storageClass = storageClass
            self.requestCharged = requestCharged
            self.replicationStatus = replicationStatus
            self.partsCount = partsCount
            self.tagCount = tagCount
            self.objectLockMode = objectLockMode
            self.objectLockRetainUntilDate = objectLockRetainUntilDate
            self.objectLockLegalHoldStatus = objectLockLegalHoldStatus
            self.objectLockEventHold = objectLockEventHold
            self.objectLockEventHoldDurationDays = objectLockEventHoldDurationDays
            self.objectLockEventHoldDurationYears = objectLockEventHoldDurationYears
            self.contentType = contentType
            self.metadata = metadata
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct ListObjectsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct CreateBucketHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?
        public var bucketArn: String?

        public init(location: String? = nil, bucketArn: String? = nil) {
            self.location = location
            self.bucketArn = bucketArn
        }
    }
}

extension AmazonS3Contracts.API.Reply {
    public struct HeadBucketHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var bucketArn: String?
        public var bucketLocationType: AmazonS3Contracts.API.Reply.HeadBucketHeaders.Values.BucketLocationType?
        public var bucketLocationName: String?
        public var bucketRegion: String?
        public var accessPointAlias: Bool?

        public init(
            bucketArn: String? = nil,
            bucketLocationType: AmazonS3Contracts.API.Reply.HeadBucketHeaders.Values.BucketLocationType? = nil,
            bucketLocationName: String? = nil,
            bucketRegion: String? = nil,
            accessPointAlias: Bool? = nil
        ) {
            self.bucketArn = bucketArn
            self.bucketLocationType = bucketLocationType
            self.bucketLocationName = bucketLocationName
            self.bucketRegion = bucketRegion
            self.accessPointAlias = accessPointAlias
        }
    }
}

extension AmazonS3Contracts.API.Reply.AbortMultipartUploadHeaders {
    public static var names: [String] { ["x-amz-request-charged", "x-amz-version-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged, versionId: values.versionId)
    }

    public var values: Values { .init(requestCharged: requestCharged, versionId: versionId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.AbortMultipartUploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?
        @Named("x-amz-version-id")
        public var versionId: String?

        public init(requestCharged: String? = nil, versionId: String? = nil) {
            self.requestCharged = requestCharged
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply.CopyObjectHeaders.Values.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.CopyObjectHeaders.Values {
    public enum ServerSideEncryption: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.CopyObjectHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "expiration": expiration as Any,
                "copySourceVersionId": copySourceVersionId as Any,
                "versionId": versionId as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestCharged": requestCharged as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.CopyObjectHeaders {
    public static var names: [String] {
        [
            "x-amz-expiration",
            "x-amz-copy-source-version-id",
            "x-amz-version-id",
            "x-amz-server-side-encryption",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-context",
            "x-amz-server-side-encryption-bucket-key-enabled",
            "x-amz-request-charged",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            expiration: values.expiration,
            copySourceVersionId: values.copySourceVersionId,
            versionId: values.versionId,
            serverSideEncryption: values.serverSideEncryption,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            sseKmsKeyId: values.sseKmsKeyId,
            sseKmsEncryptionContext: values.sseKmsEncryptionContext,
            bucketKeyEnabled: values.bucketKeyEnabled,
            requestCharged: values.requestCharged
        )
    }

    public var values: Values {
        .init(
            expiration: expiration,
            copySourceVersionId: copySourceVersionId,
            versionId: versionId,
            serverSideEncryption: serverSideEncryption,
            sseCustomerAlgorithm: sseCustomerAlgorithm,
            sseCustomerKeyMd5: sseCustomerKeyMd5,
            sseKmsKeyId: sseKmsKeyId,
            sseKmsEncryptionContext: sseKmsEncryptionContext,
            bucketKeyEnabled: bucketKeyEnabled,
            requestCharged: requestCharged
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.CopyObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expiration")
        public var expiration: String?
        @Named("x-amz-copy-source-version-id")
        public var copySourceVersionId: String?
        @Named("x-amz-version-id")
        public var versionId: String?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.CopyObjectHeaders.Values.ServerSideEncryption?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-context")
        public var sseKmsEncryptionContext: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(
            expiration: String? = nil,
            copySourceVersionId: String? = nil,
            versionId: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.CopyObjectHeaders.Values.ServerSideEncryption? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            sseKmsEncryptionContext: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            requestCharged: String? = nil
        ) {
            self.expiration = expiration
            self.copySourceVersionId = copySourceVersionId
            self.versionId = versionId
            self.serverSideEncryption = serverSideEncryption
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.CopyObjectHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "expiration": expiration as Any,
                "copySourceVersionId": copySourceVersionId as Any,
                "versionId": versionId as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestCharged": requestCharged as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ChecksumAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CRC32": .crc32
            case "CRC32C": .crc32c
            case "SHA1": .sha1
            case "SHA256": .sha256
            case "CRC64NVME": .crc64nvme
            case "SHA512": .sha512
            case "MD5": .md5
            case "XXHASH64": .xxhash64
            case "XXHASH3": .xxhash3
            case "XXHASH128": .xxhash128
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crc32: "CRC32"
        case .crc32c: "CRC32C"
        case .sha1: "SHA1"
        case .sha256: "SHA256"
        case .crc64nvme: "CRC64NVME"
        case .sha512: "SHA512"
        case .md5: "MD5"
        case .xxhash64: "XXHASH64"
        case .xxhash3: "XXHASH3"
        case .xxhash128: "XXHASH128"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ChecksumType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPOSITE": .composite
            case "FULL_OBJECT": .fullObject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .composite: "COMPOSITE"
        case .fullObject: "FULL_OBJECT"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values {
    public enum ServerSideEncryption: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values {
    public enum ChecksumAlgorithm: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case crc32
        case crc32c
        case sha1
        case sha256
        case crc64nvme
        case sha512
        case md5
        case xxhash64
        case xxhash3
        case xxhash128
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values {
    public enum ChecksumType: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case composite
        case fullObject
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "abortDate": abortDate as Any,
                "abortRuleId": abortRuleId as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestCharged": requestCharged as Any,
                "checksumAlgorithm": checksumAlgorithm as Any,
                "checksumType": checksumType as Any,
                "versionId": versionId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders {
    public static var names: [String] {
        [
            "x-amz-abort-date",
            "x-amz-abort-rule-id",
            "x-amz-server-side-encryption",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-context",
            "x-amz-server-side-encryption-bucket-key-enabled",
            "x-amz-request-charged",
            "x-amz-checksum-algorithm",
            "x-amz-checksum-type",
            "x-amz-version-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            abortDate: values.abortDate,
            abortRuleId: values.abortRuleId,
            serverSideEncryption: values.serverSideEncryption,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            sseKmsKeyId: values.sseKmsKeyId,
            sseKmsEncryptionContext: values.sseKmsEncryptionContext,
            bucketKeyEnabled: values.bucketKeyEnabled,
            requestCharged: values.requestCharged,
            checksumAlgorithm: values.checksumAlgorithm,
            checksumType: values.checksumType,
            versionId: values.versionId
        )
    }

    public var values: Values {
        .init(
            abortDate: abortDate,
            abortRuleId: abortRuleId,
            serverSideEncryption: serverSideEncryption,
            sseCustomerAlgorithm: sseCustomerAlgorithm,
            sseCustomerKeyMd5: sseCustomerKeyMd5,
            sseKmsKeyId: sseKmsKeyId,
            sseKmsEncryptionContext: sseKmsEncryptionContext,
            bucketKeyEnabled: bucketKeyEnabled,
            requestCharged: requestCharged,
            checksumAlgorithm: checksumAlgorithm,
            checksumType: checksumType,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-abort-date")
        public var abortDate: String?
        @Named("x-amz-abort-rule-id")
        public var abortRuleId: String?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ServerSideEncryption?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-context")
        public var sseKmsEncryptionContext: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?
        @Named("x-amz-request-charged")
        public var requestCharged: String?
        @Named("x-amz-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-checksum-type")
        public var checksumType: AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ChecksumType?
        @Named("x-amz-version-id")
        public var versionId: String?

        public init(
            abortDate: String? = nil,
            abortRuleId: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ServerSideEncryption? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            sseKmsEncryptionContext: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            requestCharged: String? = nil,
            checksumAlgorithm: AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ChecksumAlgorithm? = nil,
            checksumType: AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ChecksumType? = nil,
            versionId: String? = nil
        ) {
            self.abortDate = abortDate
            self.abortRuleId = abortRuleId
            self.serverSideEncryption = serverSideEncryption
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestCharged = requestCharged
            self.checksumAlgorithm = checksumAlgorithm
            self.checksumType = checksumType
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "abortDate": abortDate as Any,
                "abortRuleId": abortRuleId as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestCharged": requestCharged as Any,
                "checksumAlgorithm": checksumAlgorithm as Any,
                "checksumType": checksumType as Any,
                "versionId": versionId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.CreateSessionHeaders.Values.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.CreateSessionHeaders.Values {
    public enum ServerSideEncryption: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.CreateSessionHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "serverSideEncryption": serverSideEncryption as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.CreateSessionHeaders {
    public static var names: [String] {
        ["x-amz-server-side-encryption", "x-amz-server-side-encryption-aws-kms-key-id", "x-amz-server-side-encryption-context", "x-amz-server-side-encryption-bucket-key-enabled"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            serverSideEncryption: values.serverSideEncryption,
            sseKmsKeyId: values.sseKmsKeyId,
            sseKmsEncryptionContext: values.sseKmsEncryptionContext,
            bucketKeyEnabled: values.bucketKeyEnabled
        )
    }

    public var values: Values { .init(serverSideEncryption: serverSideEncryption, sseKmsKeyId: sseKmsKeyId, sseKmsEncryptionContext: sseKmsEncryptionContext, bucketKeyEnabled: bucketKeyEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.CreateSessionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.CreateSessionHeaders.Values.ServerSideEncryption?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-context")
        public var sseKmsEncryptionContext: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?

        public init(
            serverSideEncryption: AmazonS3Contracts.API.Reply.CreateSessionHeaders.Values.ServerSideEncryption? = nil,
            sseKmsKeyId: String? = nil,
            sseKmsEncryptionContext: String? = nil,
            bucketKeyEnabled: Bool? = nil
        ) {
            self.serverSideEncryption = serverSideEncryption
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
        }
    }
}

extension AmazonS3Contracts.API.Reply.CreateSessionHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "serverSideEncryption": serverSideEncryption as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "varies_by_storage_class": .variesByStorageClass
            case "all_storage_classes_128K": .allStorageClasses128K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .variesByStorageClass: "varies_by_storage_class"
        case .allStorageClasses128K: "all_storage_classes_128K"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders.Values {
    public enum TransitionDefaultMinimumObjectSize: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case variesByStorageClass
        case allStorageClasses128K
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders {
    public static var names: [String] { ["x-amz-transition-default-minimum-object-size"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(transitionDefaultMinimumObjectSize: values.transitionDefaultMinimumObjectSize)
    }

    public var values: Values { .init(transitionDefaultMinimumObjectSize: transitionDefaultMinimumObjectSize) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-transition-default-minimum-object-size")
        public var transitionDefaultMinimumObjectSize: AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize?

        public init(transitionDefaultMinimumObjectSize: AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize? = nil) {
            self.transitionDefaultMinimumObjectSize = transitionDefaultMinimumObjectSize
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "varies_by_storage_class": .variesByStorageClass
            case "all_storage_classes_128K": .allStorageClasses128K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .variesByStorageClass: "varies_by_storage_class"
        case .allStorageClasses128K: "all_storage_classes_128K"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders.Values {
    public enum TransitionDefaultMinimumObjectSize: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case variesByStorageClass
        case allStorageClasses128K
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders {
    public static var names: [String] { ["x-amz-transition-default-minimum-object-size"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(transitionDefaultMinimumObjectSize: values.transitionDefaultMinimumObjectSize)
    }

    public var values: Values { .init(transitionDefaultMinimumObjectSize: transitionDefaultMinimumObjectSize) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-transition-default-minimum-object-size")
        public var transitionDefaultMinimumObjectSize: AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize?

        public init(transitionDefaultMinimumObjectSize: AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize? = nil) {
            self.transitionDefaultMinimumObjectSize = transitionDefaultMinimumObjectSize
        }
    }
}

extension AmazonS3Contracts.API.Reply.DeleteObjectHeaders {
    public static var names: [String] { ["x-amz-delete-marker", "x-amz-version-id", "x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(deleteMarker: values.deleteMarker, versionId: values.versionId, requestCharged: values.requestCharged)
    }

    public var values: Values { .init(deleteMarker: deleteMarker, versionId: versionId, requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.DeleteObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-delete-marker")
        public var deleteMarker: Bool?
        @Named("x-amz-version-id")
        public var versionId: String?
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(deleteMarker: Bool? = nil, versionId: String? = nil, requestCharged: String? = nil) {
            self.deleteMarker = deleteMarker
            self.versionId = versionId
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values.ChecksumType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPOSITE": .composite
            case "FULL_OBJECT": .fullObject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .composite: "COMPOSITE"
        case .fullObject: "FULL_OBJECT"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values {
    public enum ChecksumType: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case composite
        case fullObject
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values {
    public enum ServerSideEncryption: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders {
    public static var names: [String] {
        [
            "x-amz-object-version-id",
            "ETag",
            "x-amz-checksum-crc32",
            "x-amz-checksum-crc32c",
            "x-amz-checksum-crc64nvme",
            "x-amz-checksum-sha1",
            "x-amz-checksum-sha256",
            "x-amz-checksum-sha512",
            "x-amz-checksum-md5",
            "x-amz-checksum-xxhash64",
            "x-amz-checksum-xxhash3",
            "x-amz-checksum-xxhash128",
            "x-amz-checksum-type",
            "x-amz-server-side-encryption",
            "x-amz-request-charged",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            objectVersionId: values.objectVersionId,
            eTag: values.eTag,
            checksumCrc32: values.checksumCrc32,
            checksumCrc32c: values.checksumCrc32c,
            checksumCrc64nvme: values.checksumCrc64nvme,
            checksumSha1: values.checksumSha1,
            checksumSha256: values.checksumSha256,
            checksumSha512: values.checksumSha512,
            checksumMd5: values.checksumMd5,
            checksumXxhash64: values.checksumXxhash64,
            checksumXxhash3: values.checksumXxhash3,
            checksumXxhash128: values.checksumXxhash128,
            checksumType: values.checksumType,
            serverSideEncryption: values.serverSideEncryption,
            requestCharged: values.requestCharged
        )
    }

    public var values: Values {
        .init(
            objectVersionId: objectVersionId,
            eTag: eTag,
            checksumCrc32: checksumCrc32,
            checksumCrc32c: checksumCrc32c,
            checksumCrc64nvme: checksumCrc64nvme,
            checksumSha1: checksumSha1,
            checksumSha256: checksumSha256,
            checksumSha512: checksumSha512,
            checksumMd5: checksumMd5,
            checksumXxhash64: checksumXxhash64,
            checksumXxhash3: checksumXxhash3,
            checksumXxhash128: checksumXxhash128,
            checksumType: checksumType,
            serverSideEncryption: serverSideEncryption,
            requestCharged: requestCharged
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-object-version-id")
        public var objectVersionId: String?
        @Named("ETag")
        public var eTag: String?
        @Named("x-amz-checksum-crc32")
        public var checksumCrc32: String?
        @Named("x-amz-checksum-crc32c")
        public var checksumCrc32c: String?
        @Named("x-amz-checksum-crc64nvme")
        public var checksumCrc64nvme: String?
        @Named("x-amz-checksum-sha1")
        public var checksumSha1: String?
        @Named("x-amz-checksum-sha256")
        public var checksumSha256: String?
        @Named("x-amz-checksum-sha512")
        public var checksumSha512: String?
        @Named("x-amz-checksum-md5")
        public var checksumMd5: String?
        @Named("x-amz-checksum-xxhash64")
        public var checksumXxhash64: String?
        @Named("x-amz-checksum-xxhash3")
        public var checksumXxhash3: String?
        @Named("x-amz-checksum-xxhash128")
        public var checksumXxhash128: String?
        @Named("x-amz-checksum-type")
        public var checksumType: AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values.ChecksumType?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values.ServerSideEncryption?
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(
            objectVersionId: String? = nil,
            eTag: String? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            checksumType: AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values.ChecksumType? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values.ServerSideEncryption? = nil,
            requestCharged: String? = nil
        ) {
            self.objectVersionId = objectVersionId
            self.eTag = eTag
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.checksumType = checksumType
            self.serverSideEncryption = serverSideEncryption
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.DeleteObjectAnnotationHeaders {
    public static var names: [String] { ["x-amz-object-version-id", "x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(objectVersionId: values.objectVersionId, requestCharged: values.requestCharged)
    }

    public var values: Values { .init(objectVersionId: objectVersionId, requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.DeleteObjectAnnotationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-object-version-id")
        public var objectVersionId: String?
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(objectVersionId: String? = nil, requestCharged: String? = nil) {
            self.objectVersionId = objectVersionId
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectTaggingHeaders {
    public static var names: [String] { ["x-amz-version-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(versionId: values.versionId)
    }

    public var values: Values { .init(versionId: versionId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.GetObjectTaggingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-version-id")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectTaggingHeaders {
    public static var names: [String] { ["x-amz-version-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(versionId: values.versionId)
    }

    public var values: Values { .init(versionId: versionId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.PutObjectTaggingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-version-id")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply.DeleteObjectTaggingHeaders {
    public static var names: [String] { ["x-amz-version-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(versionId: values.versionId)
    }

    public var values: Values { .init(versionId: versionId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.DeleteObjectTaggingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-version-id")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply.DeleteObjectsHeaders {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.DeleteObjectsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetBucketAccelerateConfigurationHeaders {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.GetBucketAccelerateConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetBucketLocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "af-south-1": .afSouthminusOne
            case "ap-east-1": .apEastminusOne
            case "ap-east-2": .apEast2
            case "ap-northeast-1": .apNortheastminusOne
            case "ap-northeast-2": .apNortheast2
            case "ap-northeast-3": .apNortheast3
            case "ap-south-1": .apSouthminusOne
            case "ap-south-2": .apSouth2
            case "ap-southeast-1": .apSoutheastminusOne
            case "ap-southeast-2": .apSoutheast2
            case "ap-southeast-3": .apSoutheast3
            case "ap-southeast-4": .apSoutheast4
            case "ap-southeast-5": .apSoutheast5
            case "ap-southeast-6": .apSoutheast6
            case "ap-southeast-7": .apSoutheast7
            case "ca-central-1": .caCentralminusOne
            case "ca-west-1": .caWestminusOne
            case "cn-north-1": .cnNorthminusOne
            case "cn-northwest-1": .cnNorthwestminusOne
            case "EU": .eu
            case "eu-central-1": .euCentralminusOne
            case "eu-central-2": .euCentral2
            case "eu-north-1": .euNorthminusOne
            case "eu-south-1": .euSouthminusOne
            case "eu-south-2": .euSouth2
            case "eu-west-1": .euWestminusOne
            case "eu-west-2": .euWest2
            case "eu-west-3": .euWest3
            case "il-central-1": .ilCentralminusOne
            case "me-central-1": .meCentralminusOne
            case "me-south-1": .meSouthminusOne
            case "mx-central-1": .mxCentralminusOne
            case "sa-east-1": .saEastminusOne
            case "us-east-2": .usEast2
            case "us-gov-east-1": .usGovEastminusOne
            case "us-gov-west-1": .usGovWestminusOne
            case "us-west-1": .usWestminusOne
            case "us-west-2": .usWest2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .afSouthminusOne: "af-south-1"
        case .apEastminusOne: "ap-east-1"
        case .apEast2: "ap-east-2"
        case .apNortheastminusOne: "ap-northeast-1"
        case .apNortheast2: "ap-northeast-2"
        case .apNortheast3: "ap-northeast-3"
        case .apSouthminusOne: "ap-south-1"
        case .apSouth2: "ap-south-2"
        case .apSoutheastminusOne: "ap-southeast-1"
        case .apSoutheast2: "ap-southeast-2"
        case .apSoutheast3: "ap-southeast-3"
        case .apSoutheast4: "ap-southeast-4"
        case .apSoutheast5: "ap-southeast-5"
        case .apSoutheast6: "ap-southeast-6"
        case .apSoutheast7: "ap-southeast-7"
        case .caCentralminusOne: "ca-central-1"
        case .caWestminusOne: "ca-west-1"
        case .cnNorthminusOne: "cn-north-1"
        case .cnNorthwestminusOne: "cn-northwest-1"
        case .eu: "EU"
        case .euCentralminusOne: "eu-central-1"
        case .euCentral2: "eu-central-2"
        case .euNorthminusOne: "eu-north-1"
        case .euSouthminusOne: "eu-south-1"
        case .euSouth2: "eu-south-2"
        case .euWestminusOne: "eu-west-1"
        case .euWest2: "eu-west-2"
        case .euWest3: "eu-west-3"
        case .ilCentralminusOne: "il-central-1"
        case .meCentralminusOne: "me-central-1"
        case .meSouthminusOne: "me-south-1"
        case .mxCentralminusOne: "mx-central-1"
        case .saEastminusOne: "sa-east-1"
        case .usEast2: "us-east-2"
        case .usGovEastminusOne: "us-gov-east-1"
        case .usGovWestminusOne: "us-gov-west-1"
        case .usWestminusOne: "us-west-1"
        case .usWest2: "us-west-2"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ChecksumType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPOSITE": .composite
            case "FULL_OBJECT": .fullObject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .composite: "COMPOSITE"
        case .fullObject: "FULL_OBJECT"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.StorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "REDUCED_REDUNDANCY": .reducedRedundancy
            case "STANDARD_IA": .standardIa
            case "ONEZONE_IA": .onezoneIa
            case "INTELLIGENT_TIERING": .intelligentTiering
            case "GLACIER": .glacier
            case "DEEP_ARCHIVE": .deepArchive
            case "OUTPOSTS": .outposts
            case "GLACIER_IR": .glacierIr
            case "SNOW": .snow
            case "EXPRESS_ONEZONE": .expressOnezone
            case "FSX_OPENZFS": .fsxOpenzfs
            case "FSX_ONTAP": .fsxOntap
            case "AWS_BACKUP_WARM": .awsBackupWarm
            case "AWS_BACKUP_LOW_COST_WARM": .awsBackupLowCostWarm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .reducedRedundancy: "REDUCED_REDUNDANCY"
        case .standardIa: "STANDARD_IA"
        case .onezoneIa: "ONEZONE_IA"
        case .intelligentTiering: "INTELLIGENT_TIERING"
        case .glacier: "GLACIER"
        case .deepArchive: "DEEP_ARCHIVE"
        case .outposts: "OUTPOSTS"
        case .glacierIr: "GLACIER_IR"
        case .snow: "SNOW"
        case .expressOnezone: "EXPRESS_ONEZONE"
        case .fsxOpenzfs: "FSX_OPENZFS"
        case .fsxOntap: "FSX_ONTAP"
        case .awsBackupWarm: "AWS_BACKUP_WARM"
        case .awsBackupLowCostWarm: "AWS_BACKUP_LOW_COST_WARM"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ReplicationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETE": .complete
            case "PENDING": .pending
            case "FAILED": .failed
            case "REPLICA": .replica
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "COMPLETE"
        case .pending: "PENDING"
        case .failed: "FAILED"
        case .replica: "REPLICA"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOVERNANCE": .governance
            case "COMPLIANCE": .compliance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .governance: "GOVERNANCE"
        case .compliance: "COMPLIANCE"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockLegalHoldStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ON": .on
            case "OFF": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "ON"
        case .off: "OFF"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockEventHold {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ON": .on
            case "OFF": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "ON"
        case .off: "OFF"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values {
    public enum ChecksumType: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case composite
        case fullObject
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values {
    public enum ServerSideEncryption: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values {
    public enum StorageClass: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case reducedRedundancy
        case standardIa
        case onezoneIa
        case intelligentTiering
        case glacier
        case deepArchive
        case outposts
        case glacierIr
        case snow
        case expressOnezone
        case fsxOpenzfs
        case fsxOntap
        case awsBackupWarm
        case awsBackupLowCostWarm
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values {
    public enum ReplicationStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case pending
        case failed
        case replica
        case completed
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values {
    public enum ObjectLockMode: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case governance
        case compliance
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values {
    public enum ObjectLockLegalHoldStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values {
    public enum ObjectLockEventHold: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "deleteMarker": deleteMarker as Any,
                "acceptRanges": acceptRanges as Any,
                "expiration": expiration as Any,
                "restore": restore as Any,
                "lastModified": lastModified as Any,
                "contentLength": contentLength as Any,
                "eTag": eTag as Any,
                "checksumCrc32": checksumCrc32 as Any,
                "checksumCrc32c": checksumCrc32c as Any,
                "checksumCrc64nvme": checksumCrc64nvme as Any,
                "checksumSha1": checksumSha1 as Any,
                "checksumSha256": checksumSha256 as Any,
                "checksumSha512": checksumSha512 as Any,
                "checksumMd5": checksumMd5 as Any,
                "checksumXxhash64": checksumXxhash64 as Any,
                "checksumXxhash3": checksumXxhash3 as Any,
                "checksumXxhash128": checksumXxhash128 as Any,
                "checksumType": checksumType as Any,
                "missingMeta": missingMeta as Any,
                "versionId": versionId as Any,
                "cacheControl": cacheControl as Any,
                "contentDisposition": contentDisposition as Any,
                "contentEncoding": contentEncoding as Any,
                "contentLanguage": contentLanguage as Any,
                "contentRange": contentRange as Any,
                "expires": expires as Any,
                "websiteRedirectLocation": websiteRedirectLocation as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "storageClass": storageClass as Any,
                "requestCharged": requestCharged as Any,
                "replicationStatus": replicationStatus as Any,
                "partsCount": partsCount as Any,
                "tagCount": tagCount as Any,
                "objectLockMode": objectLockMode as Any,
                "objectLockRetainUntilDate": objectLockRetainUntilDate as Any,
                "objectLockLegalHoldStatus": objectLockLegalHoldStatus as Any,
                "objectLockEventHold": objectLockEventHold as Any,
                "objectLockEventHoldDurationDays": objectLockEventHoldDurationDays as Any,
                "objectLockEventHoldDurationYears": objectLockEventHoldDurationYears as Any,
                "contentType": contentType as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders {
    public static var names: [String] {
        [
            "x-amz-delete-marker",
            "accept-ranges",
            "x-amz-expiration",
            "x-amz-restore",
            "Last-Modified",
            "Content-Length",
            "ETag",
            "x-amz-checksum-crc32",
            "x-amz-checksum-crc32c",
            "x-amz-checksum-crc64nvme",
            "x-amz-checksum-sha1",
            "x-amz-checksum-sha256",
            "x-amz-checksum-sha512",
            "x-amz-checksum-md5",
            "x-amz-checksum-xxhash64",
            "x-amz-checksum-xxhash3",
            "x-amz-checksum-xxhash128",
            "x-amz-checksum-type",
            "x-amz-missing-meta",
            "x-amz-version-id",
            "Cache-Control",
            "Content-Disposition",
            "Content-Encoding",
            "Content-Language",
            "Content-Range",
            "Expires",
            "x-amz-website-redirect-location",
            "x-amz-server-side-encryption",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-bucket-key-enabled",
            "x-amz-storage-class",
            "x-amz-request-charged",
            "x-amz-replication-status",
            "x-amz-mp-parts-count",
            "x-amz-tagging-count",
            "x-amz-object-lock-mode",
            "x-amz-object-lock-retain-until-date",
            "x-amz-object-lock-legal-hold",
            "x-amz-object-lock-event-hold",
            "x-amz-object-lock-event-hold-duration-days",
            "x-amz-object-lock-event-hold-duration-years",
            "Content-Type",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-amz-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            deleteMarker: values.deleteMarker,
            acceptRanges: values.acceptRanges,
            expiration: values.expiration,
            restore: values.restore,
            lastModified: values.lastModified,
            contentLength: values.contentLength,
            eTag: values.eTag,
            checksumCrc32: values.checksumCrc32,
            checksumCrc32c: values.checksumCrc32c,
            checksumCrc64nvme: values.checksumCrc64nvme,
            checksumSha1: values.checksumSha1,
            checksumSha256: values.checksumSha256,
            checksumSha512: values.checksumSha512,
            checksumMd5: values.checksumMd5,
            checksumXxhash64: values.checksumXxhash64,
            checksumXxhash3: values.checksumXxhash3,
            checksumXxhash128: values.checksumXxhash128,
            checksumType: values.checksumType,
            missingMeta: values.missingMeta,
            versionId: values.versionId,
            cacheControl: values.cacheControl,
            contentDisposition: values.contentDisposition,
            contentEncoding: values.contentEncoding,
            contentLanguage: values.contentLanguage,
            contentRange: values.contentRange,
            expires: values.expires,
            websiteRedirectLocation: values.websiteRedirectLocation,
            serverSideEncryption: values.serverSideEncryption,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            sseKmsKeyId: values.sseKmsKeyId,
            bucketKeyEnabled: values.bucketKeyEnabled,
            storageClass: values.storageClass,
            requestCharged: values.requestCharged,
            replicationStatus: values.replicationStatus,
            partsCount: values.partsCount,
            tagCount: values.tagCount,
            objectLockMode: values.objectLockMode,
            objectLockRetainUntilDate: values.objectLockRetainUntilDate,
            objectLockLegalHoldStatus: values.objectLockLegalHoldStatus,
            objectLockEventHold: values.objectLockEventHold,
            objectLockEventHoldDurationDays: values.objectLockEventHoldDurationDays,
            objectLockEventHoldDurationYears: values.objectLockEventHoldDurationYears,
            contentType: values.contentType,
            metadata: prefixed["x-amz-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            deleteMarker: deleteMarker,
            acceptRanges: acceptRanges,
            expiration: expiration,
            restore: restore,
            lastModified: lastModified,
            contentLength: contentLength,
            eTag: eTag,
            checksumCrc32: checksumCrc32,
            checksumCrc32c: checksumCrc32c,
            checksumCrc64nvme: checksumCrc64nvme,
            checksumSha1: checksumSha1,
            checksumSha256: checksumSha256,
            checksumSha512: checksumSha512,
            checksumMd5: checksumMd5,
            checksumXxhash64: checksumXxhash64,
            checksumXxhash3: checksumXxhash3,
            checksumXxhash128: checksumXxhash128,
            checksumType: checksumType,
            missingMeta: missingMeta,
            versionId: versionId,
            cacheControl: cacheControl,
            contentDisposition: contentDisposition,
            contentEncoding: contentEncoding,
            contentLanguage: contentLanguage,
            contentRange: contentRange,
            expires: expires,
            websiteRedirectLocation: websiteRedirectLocation,
            serverSideEncryption: serverSideEncryption,
            sseCustomerAlgorithm: sseCustomerAlgorithm,
            sseCustomerKeyMd5: sseCustomerKeyMd5,
            sseKmsKeyId: sseKmsKeyId,
            bucketKeyEnabled: bucketKeyEnabled,
            storageClass: storageClass,
            requestCharged: requestCharged,
            replicationStatus: replicationStatus,
            partsCount: partsCount,
            tagCount: tagCount,
            objectLockMode: objectLockMode,
            objectLockRetainUntilDate: objectLockRetainUntilDate,
            objectLockLegalHoldStatus: objectLockLegalHoldStatus,
            objectLockEventHold: objectLockEventHold,
            objectLockEventHoldDurationDays: objectLockEventHoldDurationDays,
            objectLockEventHoldDurationYears: objectLockEventHoldDurationYears,
            contentType: contentType
        )
    }

    public var prefixed: [String: [String: String]] { ["x-amz-meta-": metadata] }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-delete-marker")
        public var deleteMarker: Bool?
        @Named("accept-ranges")
        public var acceptRanges: String?
        @Named("x-amz-expiration")
        public var expiration: String?
        @Named("x-amz-restore")
        public var restore: String?
        @Named("Last-Modified")
        public var lastModified: String?
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("ETag")
        public var eTag: String?
        @Named("x-amz-checksum-crc32")
        public var checksumCrc32: String?
        @Named("x-amz-checksum-crc32c")
        public var checksumCrc32c: String?
        @Named("x-amz-checksum-crc64nvme")
        public var checksumCrc64nvme: String?
        @Named("x-amz-checksum-sha1")
        public var checksumSha1: String?
        @Named("x-amz-checksum-sha256")
        public var checksumSha256: String?
        @Named("x-amz-checksum-sha512")
        public var checksumSha512: String?
        @Named("x-amz-checksum-md5")
        public var checksumMd5: String?
        @Named("x-amz-checksum-xxhash64")
        public var checksumXxhash64: String?
        @Named("x-amz-checksum-xxhash3")
        public var checksumXxhash3: String?
        @Named("x-amz-checksum-xxhash128")
        public var checksumXxhash128: String?
        @Named("x-amz-checksum-type")
        public var checksumType: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ChecksumType?
        @Named("x-amz-missing-meta")
        public var missingMeta: Int32?
        @Named("x-amz-version-id")
        public var versionId: String?
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Content-Encoding")
        public var contentEncoding: String?
        @Named("Content-Language")
        public var contentLanguage: String?
        @Named("Content-Range")
        public var contentRange: String?
        @Named("Expires")
        public var expires: String?
        @Named("x-amz-website-redirect-location")
        public var websiteRedirectLocation: String?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ServerSideEncryption?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?
        @Named("x-amz-storage-class")
        public var storageClass: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.StorageClass?
        @Named("x-amz-request-charged")
        public var requestCharged: String?
        @Named("x-amz-replication-status")
        public var replicationStatus: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ReplicationStatus?
        @Named("x-amz-mp-parts-count")
        public var partsCount: Int32?
        @Named("x-amz-tagging-count")
        public var tagCount: Int32?
        @Named("x-amz-object-lock-mode")
        public var objectLockMode: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockMode?
        @Named("x-amz-object-lock-retain-until-date")
        public var objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("x-amz-object-lock-legal-hold")
        public var objectLockLegalHoldStatus: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockLegalHoldStatus?
        @Named("x-amz-object-lock-event-hold")
        public var objectLockEventHold: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockEventHold?
        @Named("x-amz-object-lock-event-hold-duration-days")
        public var objectLockEventHoldDurationDays: Int32?
        @Named("x-amz-object-lock-event-hold-duration-years")
        public var objectLockEventHoldDurationYears: Int32?
        @Named("Content-Type")
        public var contentType: String?

        public init(
            deleteMarker: Bool? = nil,
            acceptRanges: String? = nil,
            expiration: String? = nil,
            restore: String? = nil,
            lastModified: String? = nil,
            contentLength: Int64? = nil,
            eTag: String? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            checksumType: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ChecksumType? = nil,
            missingMeta: Int32? = nil,
            versionId: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentRange: String? = nil,
            expires: String? = nil,
            websiteRedirectLocation: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ServerSideEncryption? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            storageClass: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.StorageClass? = nil,
            requestCharged: String? = nil,
            replicationStatus: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ReplicationStatus? = nil,
            partsCount: Int32? = nil,
            tagCount: Int32? = nil,
            objectLockMode: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockMode? = nil,
            objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            objectLockLegalHoldStatus: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockLegalHoldStatus? = nil,
            objectLockEventHold: AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockEventHold? = nil,
            objectLockEventHoldDurationDays: Int32? = nil,
            objectLockEventHoldDurationYears: Int32? = nil,
            contentType: String? = nil
        ) {
            self.deleteMarker = deleteMarker
            self.acceptRanges = acceptRanges
            self.expiration = expiration
            self.restore = restore
            self.lastModified = lastModified
            self.contentLength = contentLength
            self.eTag = eTag
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.checksumType = checksumType
            self.missingMeta = missingMeta
            self.versionId = versionId
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentRange = contentRange
            self.expires = expires
            self.websiteRedirectLocation = websiteRedirectLocation
            self.serverSideEncryption = serverSideEncryption
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.storageClass = storageClass
            self.requestCharged = requestCharged
            self.replicationStatus = replicationStatus
            self.partsCount = partsCount
            self.tagCount = tagCount
            self.objectLockMode = objectLockMode
            self.objectLockRetainUntilDate = objectLockRetainUntilDate
            self.objectLockLegalHoldStatus = objectLockLegalHoldStatus
            self.objectLockEventHold = objectLockEventHold
            self.objectLockEventHoldDurationDays = objectLockEventHoldDurationDays
            self.objectLockEventHoldDurationYears = objectLockEventHoldDurationYears
            self.contentType = contentType
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "deleteMarker": deleteMarker as Any,
                "acceptRanges": acceptRanges as Any,
                "expiration": expiration as Any,
                "restore": restore as Any,
                "lastModified": lastModified as Any,
                "contentLength": contentLength as Any,
                "eTag": eTag as Any,
                "checksumCrc32": checksumCrc32 as Any,
                "checksumCrc32c": checksumCrc32c as Any,
                "checksumCrc64nvme": checksumCrc64nvme as Any,
                "checksumSha1": checksumSha1 as Any,
                "checksumSha256": checksumSha256 as Any,
                "checksumSha512": checksumSha512 as Any,
                "checksumMd5": checksumMd5 as Any,
                "checksumXxhash64": checksumXxhash64 as Any,
                "checksumXxhash3": checksumXxhash3 as Any,
                "checksumXxhash128": checksumXxhash128 as Any,
                "checksumType": checksumType as Any,
                "missingMeta": missingMeta as Any,
                "versionId": versionId as Any,
                "cacheControl": cacheControl as Any,
                "contentDisposition": contentDisposition as Any,
                "contentEncoding": contentEncoding as Any,
                "contentLanguage": contentLanguage as Any,
                "contentRange": contentRange as Any,
                "expires": expires as Any,
                "websiteRedirectLocation": websiteRedirectLocation as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "storageClass": storageClass as Any,
                "requestCharged": requestCharged as Any,
                "replicationStatus": replicationStatus as Any,
                "partsCount": partsCount as Any,
                "tagCount": tagCount as Any,
                "objectLockMode": objectLockMode as Any,
                "objectLockRetainUntilDate": objectLockRetainUntilDate as Any,
                "objectLockLegalHoldStatus": objectLockLegalHoldStatus as Any,
                "objectLockEventHold": objectLockEventHold as Any,
                "objectLockEventHoldDurationDays": objectLockEventHoldDurationDays as Any,
                "objectLockEventHoldDurationYears": objectLockEventHoldDurationYears as Any,
                "contentType": contentType as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectAclHeaders {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.GetObjectAclHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectAclHeaders {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.PutObjectAclHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ChecksumType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPOSITE": .composite
            case "FULL_OBJECT": .fullObject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .composite: "COMPOSITE"
        case .fullObject: "FULL_OBJECT"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ReplicationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETE": .complete
            case "PENDING": .pending
            case "FAILED": .failed
            case "REPLICA": .replica
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "COMPLETE"
        case .pending: "PENDING"
        case .failed: "FAILED"
        case .replica: "REPLICA"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values {
    public enum ChecksumType: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case composite
        case fullObject
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values {
    public enum ServerSideEncryption: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values {
    public enum ReplicationStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case pending
        case failed
        case replica
        case completed
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders {
    public static var names: [String] {
        [
            "x-amz-object-version-id",
            "Last-Modified",
            "Content-Length",
            "ETag",
            "x-amz-checksum-crc32",
            "x-amz-checksum-crc32c",
            "x-amz-checksum-crc64nvme",
            "x-amz-checksum-sha1",
            "x-amz-checksum-sha256",
            "x-amz-checksum-sha512",
            "x-amz-checksum-md5",
            "x-amz-checksum-xxhash64",
            "x-amz-checksum-xxhash3",
            "x-amz-checksum-xxhash128",
            "x-amz-checksum-type",
            "x-amz-server-side-encryption",
            "x-amz-request-charged",
            "x-amz-replication-status",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            objectVersionId: values.objectVersionId,
            lastModified: values.lastModified,
            contentLength: values.contentLength,
            eTag: values.eTag,
            checksumCrc32: values.checksumCrc32,
            checksumCrc32c: values.checksumCrc32c,
            checksumCrc64nvme: values.checksumCrc64nvme,
            checksumSha1: values.checksumSha1,
            checksumSha256: values.checksumSha256,
            checksumSha512: values.checksumSha512,
            checksumMd5: values.checksumMd5,
            checksumXxhash64: values.checksumXxhash64,
            checksumXxhash3: values.checksumXxhash3,
            checksumXxhash128: values.checksumXxhash128,
            checksumType: values.checksumType,
            serverSideEncryption: values.serverSideEncryption,
            requestCharged: values.requestCharged,
            replicationStatus: values.replicationStatus
        )
    }

    public var values: Values {
        .init(
            objectVersionId: objectVersionId,
            lastModified: lastModified,
            contentLength: contentLength,
            eTag: eTag,
            checksumCrc32: checksumCrc32,
            checksumCrc32c: checksumCrc32c,
            checksumCrc64nvme: checksumCrc64nvme,
            checksumSha1: checksumSha1,
            checksumSha256: checksumSha256,
            checksumSha512: checksumSha512,
            checksumMd5: checksumMd5,
            checksumXxhash64: checksumXxhash64,
            checksumXxhash3: checksumXxhash3,
            checksumXxhash128: checksumXxhash128,
            checksumType: checksumType,
            serverSideEncryption: serverSideEncryption,
            requestCharged: requestCharged,
            replicationStatus: replicationStatus
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-object-version-id")
        public var objectVersionId: String?
        @Named("Last-Modified")
        public var lastModified: String?
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("ETag")
        public var eTag: String?
        @Named("x-amz-checksum-crc32")
        public var checksumCrc32: String?
        @Named("x-amz-checksum-crc32c")
        public var checksumCrc32c: String?
        @Named("x-amz-checksum-crc64nvme")
        public var checksumCrc64nvme: String?
        @Named("x-amz-checksum-sha1")
        public var checksumSha1: String?
        @Named("x-amz-checksum-sha256")
        public var checksumSha256: String?
        @Named("x-amz-checksum-sha512")
        public var checksumSha512: String?
        @Named("x-amz-checksum-md5")
        public var checksumMd5: String?
        @Named("x-amz-checksum-xxhash64")
        public var checksumXxhash64: String?
        @Named("x-amz-checksum-xxhash3")
        public var checksumXxhash3: String?
        @Named("x-amz-checksum-xxhash128")
        public var checksumXxhash128: String?
        @Named("x-amz-checksum-type")
        public var checksumType: AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ChecksumType?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ServerSideEncryption?
        @Named("x-amz-request-charged")
        public var requestCharged: String?
        @Named("x-amz-replication-status")
        public var replicationStatus: AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ReplicationStatus?

        public init(
            objectVersionId: String? = nil,
            lastModified: String? = nil,
            contentLength: Int64? = nil,
            eTag: String? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            checksumType: AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ChecksumType? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ServerSideEncryption? = nil,
            requestCharged: String? = nil,
            replicationStatus: AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ReplicationStatus? = nil
        ) {
            self.objectVersionId = objectVersionId
            self.lastModified = lastModified
            self.contentLength = contentLength
            self.eTag = eTag
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.checksumType = checksumType
            self.serverSideEncryption = serverSideEncryption
            self.requestCharged = requestCharged
            self.replicationStatus = replicationStatus
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectAttributesHeaders {
    public static var names: [String] { ["x-amz-delete-marker", "Last-Modified", "x-amz-version-id", "x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(deleteMarker: values.deleteMarker, lastModified: values.lastModified, versionId: values.versionId, requestCharged: values.requestCharged)
    }

    public var values: Values { .init(deleteMarker: deleteMarker, lastModified: lastModified, versionId: versionId, requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.GetObjectAttributesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-delete-marker")
        public var deleteMarker: Bool?
        @Named("Last-Modified")
        public var lastModified: String?
        @Named("x-amz-version-id")
        public var versionId: String?
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(deleteMarker: Bool? = nil, lastModified: String? = nil, versionId: String? = nil, requestCharged: String? = nil) {
            self.deleteMarker = deleteMarker
            self.lastModified = lastModified
            self.versionId = versionId
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectLegalHoldHeaders {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.PutObjectLegalHoldHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectLockConfigurationHeaders {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.PutObjectLockConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectRetentionHeaders {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.PutObjectRetentionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetObjectTorrentHeaders {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.GetObjectTorrentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetPartHeaders.Values.MultipartUploadStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetPartHeaders.Values.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetPartHeaders.Values.StorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "REDUCED_REDUNDANCY": .reducedRedundancy
            case "STANDARD_IA": .standardIa
            case "ONEZONE_IA": .onezoneIa
            case "INTELLIGENT_TIERING": .intelligentTiering
            case "GLACIER": .glacier
            case "DEEP_ARCHIVE": .deepArchive
            case "OUTPOSTS": .outposts
            case "GLACIER_IR": .glacierIr
            case "SNOW": .snow
            case "EXPRESS_ONEZONE": .expressOnezone
            case "FSX_OPENZFS": .fsxOpenzfs
            case "FSX_ONTAP": .fsxOntap
            case "AWS_BACKUP_WARM": .awsBackupWarm
            case "AWS_BACKUP_LOW_COST_WARM": .awsBackupLowCostWarm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .reducedRedundancy: "REDUCED_REDUNDANCY"
        case .standardIa: "STANDARD_IA"
        case .onezoneIa: "ONEZONE_IA"
        case .intelligentTiering: "INTELLIGENT_TIERING"
        case .glacier: "GLACIER"
        case .deepArchive: "DEEP_ARCHIVE"
        case .outposts: "OUTPOSTS"
        case .glacierIr: "GLACIER_IR"
        case .snow: "SNOW"
        case .expressOnezone: "EXPRESS_ONEZONE"
        case .fsxOpenzfs: "FSX_OPENZFS"
        case .fsxOntap: "FSX_ONTAP"
        case .awsBackupWarm: "AWS_BACKUP_WARM"
        case .awsBackupLowCostWarm: "AWS_BACKUP_LOW_COST_WARM"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetPartHeaders.Values {
    public enum MultipartUploadStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetPartHeaders.Values {
    public enum ServerSideEncryption: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetPartHeaders.Values {
    public enum StorageClass: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case reducedRedundancy
        case standardIa
        case onezoneIa
        case intelligentTiering
        case glacier
        case deepArchive
        case outposts
        case glacierIr
        case snow
        case expressOnezone
        case fsxOpenzfs
        case fsxOntap
        case awsBackupWarm
        case awsBackupLowCostWarm
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.GetPartHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "acceptRanges": acceptRanges as Any,
                "contentLength": contentLength as Any,
                "eTag": eTag as Any,
                "multipartUploadStatus": multipartUploadStatus as Any,
                "checksumCrc32": checksumCrc32 as Any,
                "checksumCrc32c": checksumCrc32c as Any,
                "checksumCrc64nvme": checksumCrc64nvme as Any,
                "checksumSha1": checksumSha1 as Any,
                "checksumSha256": checksumSha256 as Any,
                "checksumSha512": checksumSha512 as Any,
                "checksumMd5": checksumMd5 as Any,
                "checksumXxhash64": checksumXxhash64 as Any,
                "checksumXxhash3": checksumXxhash3 as Any,
                "checksumXxhash128": checksumXxhash128 as Any,
                "versionId": versionId as Any,
                "contentRange": contentRange as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "storageClass": storageClass as Any,
                "requestCharged": requestCharged as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.GetPartHeaders {
    public static var names: [String] {
        [
            "accept-ranges",
            "Content-Length",
            "ETag",
            "x-amz-multipart-upload-status",
            "x-amz-checksum-crc32",
            "x-amz-checksum-crc32c",
            "x-amz-checksum-crc64nvme",
            "x-amz-checksum-sha1",
            "x-amz-checksum-sha256",
            "x-amz-checksum-sha512",
            "x-amz-checksum-md5",
            "x-amz-checksum-xxhash64",
            "x-amz-checksum-xxhash3",
            "x-amz-checksum-xxhash128",
            "x-amz-version-id",
            "Content-Range",
            "x-amz-server-side-encryption",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-bucket-key-enabled",
            "x-amz-storage-class",
            "x-amz-request-charged",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            acceptRanges: values.acceptRanges,
            contentLength: values.contentLength,
            eTag: values.eTag,
            multipartUploadStatus: values.multipartUploadStatus,
            checksumCrc32: values.checksumCrc32,
            checksumCrc32c: values.checksumCrc32c,
            checksumCrc64nvme: values.checksumCrc64nvme,
            checksumSha1: values.checksumSha1,
            checksumSha256: values.checksumSha256,
            checksumSha512: values.checksumSha512,
            checksumMd5: values.checksumMd5,
            checksumXxhash64: values.checksumXxhash64,
            checksumXxhash3: values.checksumXxhash3,
            checksumXxhash128: values.checksumXxhash128,
            versionId: values.versionId,
            contentRange: values.contentRange,
            serverSideEncryption: values.serverSideEncryption,
            sseKmsKeyId: values.sseKmsKeyId,
            bucketKeyEnabled: values.bucketKeyEnabled,
            storageClass: values.storageClass,
            requestCharged: values.requestCharged
        )
    }

    public var values: Values {
        .init(
            acceptRanges: acceptRanges,
            contentLength: contentLength,
            eTag: eTag,
            multipartUploadStatus: multipartUploadStatus,
            checksumCrc32: checksumCrc32,
            checksumCrc32c: checksumCrc32c,
            checksumCrc64nvme: checksumCrc64nvme,
            checksumSha1: checksumSha1,
            checksumSha256: checksumSha256,
            checksumSha512: checksumSha512,
            checksumMd5: checksumMd5,
            checksumXxhash64: checksumXxhash64,
            checksumXxhash3: checksumXxhash3,
            checksumXxhash128: checksumXxhash128,
            versionId: versionId,
            contentRange: contentRange,
            serverSideEncryption: serverSideEncryption,
            sseKmsKeyId: sseKmsKeyId,
            bucketKeyEnabled: bucketKeyEnabled,
            storageClass: storageClass,
            requestCharged: requestCharged
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.GetPartHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("accept-ranges")
        public var acceptRanges: String?
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("ETag")
        public var eTag: String?
        @Named("x-amz-multipart-upload-status")
        public var multipartUploadStatus: AmazonS3Contracts.API.Reply.GetPartHeaders.Values.MultipartUploadStatus?
        @Named("x-amz-checksum-crc32")
        public var checksumCrc32: String?
        @Named("x-amz-checksum-crc32c")
        public var checksumCrc32c: String?
        @Named("x-amz-checksum-crc64nvme")
        public var checksumCrc64nvme: String?
        @Named("x-amz-checksum-sha1")
        public var checksumSha1: String?
        @Named("x-amz-checksum-sha256")
        public var checksumSha256: String?
        @Named("x-amz-checksum-sha512")
        public var checksumSha512: String?
        @Named("x-amz-checksum-md5")
        public var checksumMd5: String?
        @Named("x-amz-checksum-xxhash64")
        public var checksumXxhash64: String?
        @Named("x-amz-checksum-xxhash3")
        public var checksumXxhash3: String?
        @Named("x-amz-checksum-xxhash128")
        public var checksumXxhash128: String?
        @Named("x-amz-version-id")
        public var versionId: String?
        @Named("Content-Range")
        public var contentRange: String?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.GetPartHeaders.Values.ServerSideEncryption?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?
        @Named("x-amz-storage-class")
        public var storageClass: AmazonS3Contracts.API.Reply.GetPartHeaders.Values.StorageClass?
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(
            acceptRanges: String? = nil,
            contentLength: Int64? = nil,
            eTag: String? = nil,
            multipartUploadStatus: AmazonS3Contracts.API.Reply.GetPartHeaders.Values.MultipartUploadStatus? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            versionId: String? = nil,
            contentRange: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.GetPartHeaders.Values.ServerSideEncryption? = nil,
            sseKmsKeyId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            storageClass: AmazonS3Contracts.API.Reply.GetPartHeaders.Values.StorageClass? = nil,
            requestCharged: String? = nil
        ) {
            self.acceptRanges = acceptRanges
            self.contentLength = contentLength
            self.eTag = eTag
            self.multipartUploadStatus = multipartUploadStatus
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.versionId = versionId
            self.contentRange = contentRange
            self.serverSideEncryption = serverSideEncryption
            self.sseKmsKeyId = sseKmsKeyId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.storageClass = storageClass
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.GetPartHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "acceptRanges": acceptRanges as Any,
                "contentLength": contentLength as Any,
                "eTag": eTag as Any,
                "multipartUploadStatus": multipartUploadStatus as Any,
                "checksumCrc32": checksumCrc32 as Any,
                "checksumCrc32c": checksumCrc32c as Any,
                "checksumCrc64nvme": checksumCrc64nvme as Any,
                "checksumSha1": checksumSha1 as Any,
                "checksumSha256": checksumSha256 as Any,
                "checksumSha512": checksumSha512 as Any,
                "checksumMd5": checksumMd5 as Any,
                "checksumXxhash64": checksumXxhash64 as Any,
                "checksumXxhash3": checksumXxhash3 as Any,
                "checksumXxhash128": checksumXxhash128 as Any,
                "versionId": versionId as Any,
                "contentRange": contentRange as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "storageClass": storageClass as Any,
                "requestCharged": requestCharged as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.ListMultipartUploadsHeaders {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.ListMultipartUploadsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.ListObjectAnnotationsHeaders {
    public static var names: [String] { ["x-amz-object-version-id", "x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(objectVersionId: values.objectVersionId, requestCharged: values.requestCharged)
    }

    public var values: Values { .init(objectVersionId: objectVersionId, requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.ListObjectAnnotationsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-object-version-id")
        public var objectVersionId: String?
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(objectVersionId: String? = nil, requestCharged: String? = nil) {
            self.objectVersionId = objectVersionId
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.ListObjectVersionsHeaders {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.ListObjectVersionsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.ListObjectsV2Headers {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.ListObjectsV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.ListPartsHeaders {
    public static var names: [String] { ["x-amz-abort-date", "x-amz-abort-rule-id", "x-amz-request-charged", "x-amz-version-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(abortDate: values.abortDate, abortRuleId: values.abortRuleId, requestCharged: values.requestCharged, versionId: values.versionId)
    }

    public var values: Values { .init(abortDate: abortDate, abortRuleId: abortRuleId, requestCharged: requestCharged, versionId: versionId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.ListPartsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-abort-date")
        public var abortDate: String?
        @Named("x-amz-abort-rule-id")
        public var abortRuleId: String?
        @Named("x-amz-request-charged")
        public var requestCharged: String?
        @Named("x-amz-version-id")
        public var versionId: String?

        public init(abortDate: String? = nil, abortRuleId: String? = nil, requestCharged: String? = nil, versionId: String? = nil) {
            self.abortDate = abortDate
            self.abortRuleId = abortRuleId
            self.requestCharged = requestCharged
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.ChecksumType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPOSITE": .composite
            case "FULL_OBJECT": .fullObject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .composite: "COMPOSITE"
        case .fullObject: "FULL_OBJECT"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectHeaders.Values {
    public enum ChecksumType: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case composite
        case fullObject
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectHeaders.Values {
    public enum ServerSideEncryption: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "expiration": expiration as Any,
                "eTag": eTag as Any,
                "checksumCrc32": checksumCrc32 as Any,
                "checksumCrc32c": checksumCrc32c as Any,
                "checksumCrc64nvme": checksumCrc64nvme as Any,
                "checksumSha1": checksumSha1 as Any,
                "checksumSha256": checksumSha256 as Any,
                "checksumSha512": checksumSha512 as Any,
                "checksumMd5": checksumMd5 as Any,
                "checksumXxhash64": checksumXxhash64 as Any,
                "checksumXxhash3": checksumXxhash3 as Any,
                "checksumXxhash128": checksumXxhash128 as Any,
                "checksumType": checksumType as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "versionId": versionId as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "size": size as Any,
                "requestCharged": requestCharged as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectHeaders {
    public static var names: [String] {
        [
            "x-amz-expiration",
            "ETag",
            "x-amz-checksum-crc32",
            "x-amz-checksum-crc32c",
            "x-amz-checksum-crc64nvme",
            "x-amz-checksum-sha1",
            "x-amz-checksum-sha256",
            "x-amz-checksum-sha512",
            "x-amz-checksum-md5",
            "x-amz-checksum-xxhash64",
            "x-amz-checksum-xxhash3",
            "x-amz-checksum-xxhash128",
            "x-amz-checksum-type",
            "x-amz-server-side-encryption",
            "x-amz-version-id",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-context",
            "x-amz-server-side-encryption-bucket-key-enabled",
            "x-amz-object-size",
            "x-amz-request-charged",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            expiration: values.expiration,
            eTag: values.eTag,
            checksumCrc32: values.checksumCrc32,
            checksumCrc32c: values.checksumCrc32c,
            checksumCrc64nvme: values.checksumCrc64nvme,
            checksumSha1: values.checksumSha1,
            checksumSha256: values.checksumSha256,
            checksumSha512: values.checksumSha512,
            checksumMd5: values.checksumMd5,
            checksumXxhash64: values.checksumXxhash64,
            checksumXxhash3: values.checksumXxhash3,
            checksumXxhash128: values.checksumXxhash128,
            checksumType: values.checksumType,
            serverSideEncryption: values.serverSideEncryption,
            versionId: values.versionId,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            sseKmsKeyId: values.sseKmsKeyId,
            sseKmsEncryptionContext: values.sseKmsEncryptionContext,
            bucketKeyEnabled: values.bucketKeyEnabled,
            size: values.size,
            requestCharged: values.requestCharged
        )
    }

    public var values: Values {
        .init(
            expiration: expiration,
            eTag: eTag,
            checksumCrc32: checksumCrc32,
            checksumCrc32c: checksumCrc32c,
            checksumCrc64nvme: checksumCrc64nvme,
            checksumSha1: checksumSha1,
            checksumSha256: checksumSha256,
            checksumSha512: checksumSha512,
            checksumMd5: checksumMd5,
            checksumXxhash64: checksumXxhash64,
            checksumXxhash3: checksumXxhash3,
            checksumXxhash128: checksumXxhash128,
            checksumType: checksumType,
            serverSideEncryption: serverSideEncryption,
            versionId: versionId,
            sseCustomerAlgorithm: sseCustomerAlgorithm,
            sseCustomerKeyMd5: sseCustomerKeyMd5,
            sseKmsKeyId: sseKmsKeyId,
            sseKmsEncryptionContext: sseKmsEncryptionContext,
            bucketKeyEnabled: bucketKeyEnabled,
            size: size,
            requestCharged: requestCharged
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.PutObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expiration")
        public var expiration: String?
        @Named("ETag")
        public var eTag: String?
        @Named("x-amz-checksum-crc32")
        public var checksumCrc32: String?
        @Named("x-amz-checksum-crc32c")
        public var checksumCrc32c: String?
        @Named("x-amz-checksum-crc64nvme")
        public var checksumCrc64nvme: String?
        @Named("x-amz-checksum-sha1")
        public var checksumSha1: String?
        @Named("x-amz-checksum-sha256")
        public var checksumSha256: String?
        @Named("x-amz-checksum-sha512")
        public var checksumSha512: String?
        @Named("x-amz-checksum-md5")
        public var checksumMd5: String?
        @Named("x-amz-checksum-xxhash64")
        public var checksumXxhash64: String?
        @Named("x-amz-checksum-xxhash3")
        public var checksumXxhash3: String?
        @Named("x-amz-checksum-xxhash128")
        public var checksumXxhash128: String?
        @Named("x-amz-checksum-type")
        public var checksumType: AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.ChecksumType?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.ServerSideEncryption?
        @Named("x-amz-version-id")
        public var versionId: String?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-context")
        public var sseKmsEncryptionContext: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?
        @Named("x-amz-object-size")
        public var size: Int64?
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(
            expiration: String? = nil,
            eTag: String? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            checksumType: AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.ChecksumType? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.ServerSideEncryption? = nil,
            versionId: String? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            sseKmsEncryptionContext: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            size: Int64? = nil,
            requestCharged: String? = nil
        ) {
            self.expiration = expiration
            self.eTag = eTag
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.checksumType = checksumType
            self.serverSideEncryption = serverSideEncryption
            self.versionId = versionId
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
            self.size = size
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.PutObjectHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "expiration": expiration as Any,
                "eTag": eTag as Any,
                "checksumCrc32": checksumCrc32 as Any,
                "checksumCrc32c": checksumCrc32c as Any,
                "checksumCrc64nvme": checksumCrc64nvme as Any,
                "checksumSha1": checksumSha1 as Any,
                "checksumSha256": checksumSha256 as Any,
                "checksumSha512": checksumSha512 as Any,
                "checksumMd5": checksumMd5 as Any,
                "checksumXxhash64": checksumXxhash64 as Any,
                "checksumXxhash3": checksumXxhash3 as Any,
                "checksumXxhash128": checksumXxhash128 as Any,
                "checksumType": checksumType as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "versionId": versionId as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "size": size as Any,
                "requestCharged": requestCharged as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.RestoreObjectHeaders {
    public static var names: [String] { ["x-amz-request-charged", "x-amz-restore-output-path"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged, restoreOutputPath: values.restoreOutputPath)
    }

    public var values: Values { .init(requestCharged: requestCharged, restoreOutputPath: restoreOutputPath) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.RestoreObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?
        @Named("x-amz-restore-output-path")
        public var restoreOutputPath: String?

        public init(requestCharged: String? = nil, restoreOutputPath: String? = nil) {
            self.requestCharged = requestCharged
            self.restoreOutputPath = restoreOutputPath
        }
    }
}

extension AmazonS3Contracts.API.Reply.UpdateObjectEncryptionHeaders {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.UpdateObjectEncryptionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.UploadPartHeaders.Values.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.UploadPartHeaders.Values {
    public enum ServerSideEncryption: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.UploadPartHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "serverSideEncryption": serverSideEncryption as Any,
                "eTag": eTag as Any,
                "checksumCrc32": checksumCrc32 as Any,
                "checksumCrc32c": checksumCrc32c as Any,
                "checksumCrc64nvme": checksumCrc64nvme as Any,
                "checksumSha1": checksumSha1 as Any,
                "checksumSha256": checksumSha256 as Any,
                "checksumSha512": checksumSha512 as Any,
                "checksumMd5": checksumMd5 as Any,
                "checksumXxhash64": checksumXxhash64 as Any,
                "checksumXxhash3": checksumXxhash3 as Any,
                "checksumXxhash128": checksumXxhash128 as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestCharged": requestCharged as Any,
                "versionId": versionId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.UploadPartHeaders {
    public static var names: [String] {
        [
            "x-amz-server-side-encryption",
            "ETag",
            "x-amz-checksum-crc32",
            "x-amz-checksum-crc32c",
            "x-amz-checksum-crc64nvme",
            "x-amz-checksum-sha1",
            "x-amz-checksum-sha256",
            "x-amz-checksum-sha512",
            "x-amz-checksum-md5",
            "x-amz-checksum-xxhash64",
            "x-amz-checksum-xxhash3",
            "x-amz-checksum-xxhash128",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-bucket-key-enabled",
            "x-amz-request-charged",
            "x-amz-version-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            serverSideEncryption: values.serverSideEncryption,
            eTag: values.eTag,
            checksumCrc32: values.checksumCrc32,
            checksumCrc32c: values.checksumCrc32c,
            checksumCrc64nvme: values.checksumCrc64nvme,
            checksumSha1: values.checksumSha1,
            checksumSha256: values.checksumSha256,
            checksumSha512: values.checksumSha512,
            checksumMd5: values.checksumMd5,
            checksumXxhash64: values.checksumXxhash64,
            checksumXxhash3: values.checksumXxhash3,
            checksumXxhash128: values.checksumXxhash128,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            sseKmsKeyId: values.sseKmsKeyId,
            bucketKeyEnabled: values.bucketKeyEnabled,
            requestCharged: values.requestCharged,
            versionId: values.versionId
        )
    }

    public var values: Values {
        .init(
            serverSideEncryption: serverSideEncryption,
            eTag: eTag,
            checksumCrc32: checksumCrc32,
            checksumCrc32c: checksumCrc32c,
            checksumCrc64nvme: checksumCrc64nvme,
            checksumSha1: checksumSha1,
            checksumSha256: checksumSha256,
            checksumSha512: checksumSha512,
            checksumMd5: checksumMd5,
            checksumXxhash64: checksumXxhash64,
            checksumXxhash3: checksumXxhash3,
            checksumXxhash128: checksumXxhash128,
            sseCustomerAlgorithm: sseCustomerAlgorithm,
            sseCustomerKeyMd5: sseCustomerKeyMd5,
            sseKmsKeyId: sseKmsKeyId,
            bucketKeyEnabled: bucketKeyEnabled,
            requestCharged: requestCharged,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.UploadPartHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.UploadPartHeaders.Values.ServerSideEncryption?
        @Named("ETag")
        public var eTag: String?
        @Named("x-amz-checksum-crc32")
        public var checksumCrc32: String?
        @Named("x-amz-checksum-crc32c")
        public var checksumCrc32c: String?
        @Named("x-amz-checksum-crc64nvme")
        public var checksumCrc64nvme: String?
        @Named("x-amz-checksum-sha1")
        public var checksumSha1: String?
        @Named("x-amz-checksum-sha256")
        public var checksumSha256: String?
        @Named("x-amz-checksum-sha512")
        public var checksumSha512: String?
        @Named("x-amz-checksum-md5")
        public var checksumMd5: String?
        @Named("x-amz-checksum-xxhash64")
        public var checksumXxhash64: String?
        @Named("x-amz-checksum-xxhash3")
        public var checksumXxhash3: String?
        @Named("x-amz-checksum-xxhash128")
        public var checksumXxhash128: String?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?
        @Named("x-amz-request-charged")
        public var requestCharged: String?
        @Named("x-amz-version-id")
        public var versionId: String?

        public init(
            serverSideEncryption: AmazonS3Contracts.API.Reply.UploadPartHeaders.Values.ServerSideEncryption? = nil,
            eTag: String? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            requestCharged: String? = nil,
            versionId: String? = nil
        ) {
            self.serverSideEncryption = serverSideEncryption
            self.eTag = eTag
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestCharged = requestCharged
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply.UploadPartHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "serverSideEncryption": serverSideEncryption as Any,
                "eTag": eTag as Any,
                "checksumCrc32": checksumCrc32 as Any,
                "checksumCrc32c": checksumCrc32c as Any,
                "checksumCrc64nvme": checksumCrc64nvme as Any,
                "checksumSha1": checksumSha1 as Any,
                "checksumSha256": checksumSha256 as Any,
                "checksumSha512": checksumSha512 as Any,
                "checksumMd5": checksumMd5 as Any,
                "checksumXxhash64": checksumXxhash64 as Any,
                "checksumXxhash3": checksumXxhash3 as Any,
                "checksumXxhash128": checksumXxhash128 as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestCharged": requestCharged as Any,
                "versionId": versionId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.UploadPartCopyHeaders.Values.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.UploadPartCopyHeaders.Values {
    public enum ServerSideEncryption: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.UploadPartCopyHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySourceVersionId": copySourceVersionId as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestCharged": requestCharged as Any,
                "versionId": versionId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.UploadPartCopyHeaders {
    public static var names: [String] {
        [
            "x-amz-copy-source-version-id",
            "x-amz-server-side-encryption",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-bucket-key-enabled",
            "x-amz-request-charged",
            "x-amz-version-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            copySourceVersionId: values.copySourceVersionId,
            serverSideEncryption: values.serverSideEncryption,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            sseKmsKeyId: values.sseKmsKeyId,
            bucketKeyEnabled: values.bucketKeyEnabled,
            requestCharged: values.requestCharged,
            versionId: values.versionId
        )
    }

    public var values: Values {
        .init(
            copySourceVersionId: copySourceVersionId,
            serverSideEncryption: serverSideEncryption,
            sseCustomerAlgorithm: sseCustomerAlgorithm,
            sseCustomerKeyMd5: sseCustomerKeyMd5,
            sseKmsKeyId: sseKmsKeyId,
            bucketKeyEnabled: bucketKeyEnabled,
            requestCharged: requestCharged,
            versionId: versionId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.UploadPartCopyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-copy-source-version-id")
        public var copySourceVersionId: String?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.UploadPartCopyHeaders.Values.ServerSideEncryption?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?
        @Named("x-amz-request-charged")
        public var requestCharged: String?
        @Named("x-amz-version-id")
        public var versionId: String?

        public init(
            copySourceVersionId: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.UploadPartCopyHeaders.Values.ServerSideEncryption? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            requestCharged: String? = nil,
            versionId: String? = nil
        ) {
            self.copySourceVersionId = copySourceVersionId
            self.serverSideEncryption = serverSideEncryption
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestCharged = requestCharged
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts.API.Reply.UploadPartCopyHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySourceVersionId": copySourceVersionId as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestCharged": requestCharged as Any,
                "versionId": versionId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders.Values.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders.Values {
    public enum ServerSideEncryption: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "expiration": expiration as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "versionId": versionId as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestCharged": requestCharged as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders {
    public static var names: [String] {
        [
            "x-amz-expiration",
            "x-amz-server-side-encryption",
            "x-amz-version-id",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-bucket-key-enabled",
            "x-amz-request-charged",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            expiration: values.expiration,
            serverSideEncryption: values.serverSideEncryption,
            versionId: values.versionId,
            sseKmsKeyId: values.sseKmsKeyId,
            bucketKeyEnabled: values.bucketKeyEnabled,
            requestCharged: values.requestCharged
        )
    }

    public var values: Values {
        .init(expiration: expiration, serverSideEncryption: serverSideEncryption, versionId: versionId, sseKmsKeyId: sseKmsKeyId, bucketKeyEnabled: bucketKeyEnabled, requestCharged: requestCharged)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expiration")
        public var expiration: String?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders.Values.ServerSideEncryption?
        @Named("x-amz-version-id")
        public var versionId: String?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(
            expiration: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders.Values.ServerSideEncryption? = nil,
            versionId: String? = nil,
            sseKmsKeyId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            requestCharged: String? = nil
        ) {
            self.expiration = expiration
            self.serverSideEncryption = serverSideEncryption
            self.versionId = versionId
            self.sseKmsKeyId = sseKmsKeyId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "expiration": expiration as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "versionId": versionId as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestCharged": requestCharged as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ArchiveStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARCHIVE_ACCESS": .archiveAccess
            case "DEEP_ARCHIVE_ACCESS": .deepArchiveAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .archiveAccess: "ARCHIVE_ACCESS"
        case .deepArchiveAccess: "DEEP_ARCHIVE_ACCESS"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ChecksumType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPOSITE": .composite
            case "FULL_OBJECT": .fullObject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .composite: "COMPOSITE"
        case .fullObject: "FULL_OBJECT"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.StorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "REDUCED_REDUNDANCY": .reducedRedundancy
            case "STANDARD_IA": .standardIa
            case "ONEZONE_IA": .onezoneIa
            case "INTELLIGENT_TIERING": .intelligentTiering
            case "GLACIER": .glacier
            case "DEEP_ARCHIVE": .deepArchive
            case "OUTPOSTS": .outposts
            case "GLACIER_IR": .glacierIr
            case "SNOW": .snow
            case "EXPRESS_ONEZONE": .expressOnezone
            case "FSX_OPENZFS": .fsxOpenzfs
            case "FSX_ONTAP": .fsxOntap
            case "AWS_BACKUP_WARM": .awsBackupWarm
            case "AWS_BACKUP_LOW_COST_WARM": .awsBackupLowCostWarm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .reducedRedundancy: "REDUCED_REDUNDANCY"
        case .standardIa: "STANDARD_IA"
        case .onezoneIa: "ONEZONE_IA"
        case .intelligentTiering: "INTELLIGENT_TIERING"
        case .glacier: "GLACIER"
        case .deepArchive: "DEEP_ARCHIVE"
        case .outposts: "OUTPOSTS"
        case .glacierIr: "GLACIER_IR"
        case .snow: "SNOW"
        case .expressOnezone: "EXPRESS_ONEZONE"
        case .fsxOpenzfs: "FSX_OPENZFS"
        case .fsxOntap: "FSX_ONTAP"
        case .awsBackupWarm: "AWS_BACKUP_WARM"
        case .awsBackupLowCostWarm: "AWS_BACKUP_LOW_COST_WARM"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ReplicationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETE": .complete
            case "PENDING": .pending
            case "FAILED": .failed
            case "REPLICA": .replica
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "COMPLETE"
        case .pending: "PENDING"
        case .failed: "FAILED"
        case .replica: "REPLICA"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOVERNANCE": .governance
            case "COMPLIANCE": .compliance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .governance: "GOVERNANCE"
        case .compliance: "COMPLIANCE"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockLegalHoldStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ON": .on
            case "OFF": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "ON"
        case .off: "OFF"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockEventHold {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ON": .on
            case "OFF": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "ON"
        case .off: "OFF"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values {
    public enum ArchiveStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case archiveAccess
        case deepArchiveAccess
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values {
    public enum ChecksumType: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case composite
        case fullObject
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values {
    public enum ServerSideEncryption: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values {
    public enum StorageClass: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case reducedRedundancy
        case standardIa
        case onezoneIa
        case intelligentTiering
        case glacier
        case deepArchive
        case outposts
        case glacierIr
        case snow
        case expressOnezone
        case fsxOpenzfs
        case fsxOntap
        case awsBackupWarm
        case awsBackupLowCostWarm
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values {
    public enum ReplicationStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case pending
        case failed
        case replica
        case completed
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values {
    public enum ObjectLockMode: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case governance
        case compliance
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values {
    public enum ObjectLockLegalHoldStatus: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values {
    public enum ObjectLockEventHold: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "deleteMarker": deleteMarker as Any,
                "acceptRanges": acceptRanges as Any,
                "expiration": expiration as Any,
                "restore": restore as Any,
                "archiveStatus": archiveStatus as Any,
                "lastModified": lastModified as Any,
                "contentLength": contentLength as Any,
                "checksumCrc32": checksumCrc32 as Any,
                "checksumCrc32c": checksumCrc32c as Any,
                "checksumCrc64nvme": checksumCrc64nvme as Any,
                "checksumSha1": checksumSha1 as Any,
                "checksumSha256": checksumSha256 as Any,
                "checksumSha512": checksumSha512 as Any,
                "checksumMd5": checksumMd5 as Any,
                "checksumXxhash64": checksumXxhash64 as Any,
                "checksumXxhash3": checksumXxhash3 as Any,
                "checksumXxhash128": checksumXxhash128 as Any,
                "checksumType": checksumType as Any,
                "eTag": eTag as Any,
                "missingMeta": missingMeta as Any,
                "versionId": versionId as Any,
                "cacheControl": cacheControl as Any,
                "contentDisposition": contentDisposition as Any,
                "contentEncoding": contentEncoding as Any,
                "contentLanguage": contentLanguage as Any,
                "contentRange": contentRange as Any,
                "expires": expires as Any,
                "websiteRedirectLocation": websiteRedirectLocation as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "storageClass": storageClass as Any,
                "requestCharged": requestCharged as Any,
                "replicationStatus": replicationStatus as Any,
                "partsCount": partsCount as Any,
                "tagCount": tagCount as Any,
                "objectLockMode": objectLockMode as Any,
                "objectLockRetainUntilDate": objectLockRetainUntilDate as Any,
                "objectLockLegalHoldStatus": objectLockLegalHoldStatus as Any,
                "objectLockEventHold": objectLockEventHold as Any,
                "objectLockEventHoldDurationDays": objectLockEventHoldDurationDays as Any,
                "objectLockEventHoldDurationYears": objectLockEventHoldDurationYears as Any,
                "contentType": contentType as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders {
    public static var names: [String] {
        [
            "x-amz-delete-marker",
            "accept-ranges",
            "x-amz-expiration",
            "x-amz-restore",
            "x-amz-archive-status",
            "Last-Modified",
            "Content-Length",
            "x-amz-checksum-crc32",
            "x-amz-checksum-crc32c",
            "x-amz-checksum-crc64nvme",
            "x-amz-checksum-sha1",
            "x-amz-checksum-sha256",
            "x-amz-checksum-sha512",
            "x-amz-checksum-md5",
            "x-amz-checksum-xxhash64",
            "x-amz-checksum-xxhash3",
            "x-amz-checksum-xxhash128",
            "x-amz-checksum-type",
            "ETag",
            "x-amz-missing-meta",
            "x-amz-version-id",
            "Cache-Control",
            "Content-Disposition",
            "Content-Encoding",
            "Content-Language",
            "Content-Range",
            "Expires",
            "x-amz-website-redirect-location",
            "x-amz-server-side-encryption",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-bucket-key-enabled",
            "x-amz-storage-class",
            "x-amz-request-charged",
            "x-amz-replication-status",
            "x-amz-mp-parts-count",
            "x-amz-tagging-count",
            "x-amz-object-lock-mode",
            "x-amz-object-lock-retain-until-date",
            "x-amz-object-lock-legal-hold",
            "x-amz-object-lock-event-hold",
            "x-amz-object-lock-event-hold-duration-days",
            "x-amz-object-lock-event-hold-duration-years",
            "Content-Type",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-amz-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            deleteMarker: values.deleteMarker,
            acceptRanges: values.acceptRanges,
            expiration: values.expiration,
            restore: values.restore,
            archiveStatus: values.archiveStatus,
            lastModified: values.lastModified,
            contentLength: values.contentLength,
            checksumCrc32: values.checksumCrc32,
            checksumCrc32c: values.checksumCrc32c,
            checksumCrc64nvme: values.checksumCrc64nvme,
            checksumSha1: values.checksumSha1,
            checksumSha256: values.checksumSha256,
            checksumSha512: values.checksumSha512,
            checksumMd5: values.checksumMd5,
            checksumXxhash64: values.checksumXxhash64,
            checksumXxhash3: values.checksumXxhash3,
            checksumXxhash128: values.checksumXxhash128,
            checksumType: values.checksumType,
            eTag: values.eTag,
            missingMeta: values.missingMeta,
            versionId: values.versionId,
            cacheControl: values.cacheControl,
            contentDisposition: values.contentDisposition,
            contentEncoding: values.contentEncoding,
            contentLanguage: values.contentLanguage,
            contentRange: values.contentRange,
            expires: values.expires,
            websiteRedirectLocation: values.websiteRedirectLocation,
            serverSideEncryption: values.serverSideEncryption,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            sseKmsKeyId: values.sseKmsKeyId,
            bucketKeyEnabled: values.bucketKeyEnabled,
            storageClass: values.storageClass,
            requestCharged: values.requestCharged,
            replicationStatus: values.replicationStatus,
            partsCount: values.partsCount,
            tagCount: values.tagCount,
            objectLockMode: values.objectLockMode,
            objectLockRetainUntilDate: values.objectLockRetainUntilDate,
            objectLockLegalHoldStatus: values.objectLockLegalHoldStatus,
            objectLockEventHold: values.objectLockEventHold,
            objectLockEventHoldDurationDays: values.objectLockEventHoldDurationDays,
            objectLockEventHoldDurationYears: values.objectLockEventHoldDurationYears,
            contentType: values.contentType,
            metadata: prefixed["x-amz-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            deleteMarker: deleteMarker,
            acceptRanges: acceptRanges,
            expiration: expiration,
            restore: restore,
            archiveStatus: archiveStatus,
            lastModified: lastModified,
            contentLength: contentLength,
            checksumCrc32: checksumCrc32,
            checksumCrc32c: checksumCrc32c,
            checksumCrc64nvme: checksumCrc64nvme,
            checksumSha1: checksumSha1,
            checksumSha256: checksumSha256,
            checksumSha512: checksumSha512,
            checksumMd5: checksumMd5,
            checksumXxhash64: checksumXxhash64,
            checksumXxhash3: checksumXxhash3,
            checksumXxhash128: checksumXxhash128,
            checksumType: checksumType,
            eTag: eTag,
            missingMeta: missingMeta,
            versionId: versionId,
            cacheControl: cacheControl,
            contentDisposition: contentDisposition,
            contentEncoding: contentEncoding,
            contentLanguage: contentLanguage,
            contentRange: contentRange,
            expires: expires,
            websiteRedirectLocation: websiteRedirectLocation,
            serverSideEncryption: serverSideEncryption,
            sseCustomerAlgorithm: sseCustomerAlgorithm,
            sseCustomerKeyMd5: sseCustomerKeyMd5,
            sseKmsKeyId: sseKmsKeyId,
            bucketKeyEnabled: bucketKeyEnabled,
            storageClass: storageClass,
            requestCharged: requestCharged,
            replicationStatus: replicationStatus,
            partsCount: partsCount,
            tagCount: tagCount,
            objectLockMode: objectLockMode,
            objectLockRetainUntilDate: objectLockRetainUntilDate,
            objectLockLegalHoldStatus: objectLockLegalHoldStatus,
            objectLockEventHold: objectLockEventHold,
            objectLockEventHoldDurationDays: objectLockEventHoldDurationDays,
            objectLockEventHoldDurationYears: objectLockEventHoldDurationYears,
            contentType: contentType
        )
    }

    public var prefixed: [String: [String: String]] { ["x-amz-meta-": metadata] }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-delete-marker")
        public var deleteMarker: Bool?
        @Named("accept-ranges")
        public var acceptRanges: String?
        @Named("x-amz-expiration")
        public var expiration: String?
        @Named("x-amz-restore")
        public var restore: String?
        @Named("x-amz-archive-status")
        public var archiveStatus: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ArchiveStatus?
        @Named("Last-Modified")
        public var lastModified: String?
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("x-amz-checksum-crc32")
        public var checksumCrc32: String?
        @Named("x-amz-checksum-crc32c")
        public var checksumCrc32c: String?
        @Named("x-amz-checksum-crc64nvme")
        public var checksumCrc64nvme: String?
        @Named("x-amz-checksum-sha1")
        public var checksumSha1: String?
        @Named("x-amz-checksum-sha256")
        public var checksumSha256: String?
        @Named("x-amz-checksum-sha512")
        public var checksumSha512: String?
        @Named("x-amz-checksum-md5")
        public var checksumMd5: String?
        @Named("x-amz-checksum-xxhash64")
        public var checksumXxhash64: String?
        @Named("x-amz-checksum-xxhash3")
        public var checksumXxhash3: String?
        @Named("x-amz-checksum-xxhash128")
        public var checksumXxhash128: String?
        @Named("x-amz-checksum-type")
        public var checksumType: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ChecksumType?
        @Named("ETag")
        public var eTag: String?
        @Named("x-amz-missing-meta")
        public var missingMeta: Int32?
        @Named("x-amz-version-id")
        public var versionId: String?
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Content-Encoding")
        public var contentEncoding: String?
        @Named("Content-Language")
        public var contentLanguage: String?
        @Named("Content-Range")
        public var contentRange: String?
        @Named("Expires")
        public var expires: String?
        @Named("x-amz-website-redirect-location")
        public var websiteRedirectLocation: String?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ServerSideEncryption?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?
        @Named("x-amz-storage-class")
        public var storageClass: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.StorageClass?
        @Named("x-amz-request-charged")
        public var requestCharged: String?
        @Named("x-amz-replication-status")
        public var replicationStatus: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ReplicationStatus?
        @Named("x-amz-mp-parts-count")
        public var partsCount: Int32?
        @Named("x-amz-tagging-count")
        public var tagCount: Int32?
        @Named("x-amz-object-lock-mode")
        public var objectLockMode: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockMode?
        @Named("x-amz-object-lock-retain-until-date")
        public var objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("x-amz-object-lock-legal-hold")
        public var objectLockLegalHoldStatus: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockLegalHoldStatus?
        @Named("x-amz-object-lock-event-hold")
        public var objectLockEventHold: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockEventHold?
        @Named("x-amz-object-lock-event-hold-duration-days")
        public var objectLockEventHoldDurationDays: Int32?
        @Named("x-amz-object-lock-event-hold-duration-years")
        public var objectLockEventHoldDurationYears: Int32?
        @Named("Content-Type")
        public var contentType: String?

        public init(
            deleteMarker: Bool? = nil,
            acceptRanges: String? = nil,
            expiration: String? = nil,
            restore: String? = nil,
            archiveStatus: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ArchiveStatus? = nil,
            lastModified: String? = nil,
            contentLength: Int64? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil,
            checksumType: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ChecksumType? = nil,
            eTag: String? = nil,
            missingMeta: Int32? = nil,
            versionId: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentRange: String? = nil,
            expires: String? = nil,
            websiteRedirectLocation: String? = nil,
            serverSideEncryption: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ServerSideEncryption? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            storageClass: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.StorageClass? = nil,
            requestCharged: String? = nil,
            replicationStatus: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ReplicationStatus? = nil,
            partsCount: Int32? = nil,
            tagCount: Int32? = nil,
            objectLockMode: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockMode? = nil,
            objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            objectLockLegalHoldStatus: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockLegalHoldStatus? = nil,
            objectLockEventHold: AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockEventHold? = nil,
            objectLockEventHoldDurationDays: Int32? = nil,
            objectLockEventHoldDurationYears: Int32? = nil,
            contentType: String? = nil
        ) {
            self.deleteMarker = deleteMarker
            self.acceptRanges = acceptRanges
            self.expiration = expiration
            self.restore = restore
            self.archiveStatus = archiveStatus
            self.lastModified = lastModified
            self.contentLength = contentLength
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
            self.checksumType = checksumType
            self.eTag = eTag
            self.missingMeta = missingMeta
            self.versionId = versionId
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentRange = contentRange
            self.expires = expires
            self.websiteRedirectLocation = websiteRedirectLocation
            self.serverSideEncryption = serverSideEncryption
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.storageClass = storageClass
            self.requestCharged = requestCharged
            self.replicationStatus = replicationStatus
            self.partsCount = partsCount
            self.tagCount = tagCount
            self.objectLockMode = objectLockMode
            self.objectLockRetainUntilDate = objectLockRetainUntilDate
            self.objectLockLegalHoldStatus = objectLockLegalHoldStatus
            self.objectLockEventHold = objectLockEventHold
            self.objectLockEventHoldDurationDays = objectLockEventHoldDurationDays
            self.objectLockEventHoldDurationYears = objectLockEventHoldDurationYears
            self.contentType = contentType
        }
    }
}

extension AmazonS3Contracts.API.Reply.HeadObjectHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "deleteMarker": deleteMarker as Any,
                "acceptRanges": acceptRanges as Any,
                "expiration": expiration as Any,
                "restore": restore as Any,
                "archiveStatus": archiveStatus as Any,
                "lastModified": lastModified as Any,
                "contentLength": contentLength as Any,
                "checksumCrc32": checksumCrc32 as Any,
                "checksumCrc32c": checksumCrc32c as Any,
                "checksumCrc64nvme": checksumCrc64nvme as Any,
                "checksumSha1": checksumSha1 as Any,
                "checksumSha256": checksumSha256 as Any,
                "checksumSha512": checksumSha512 as Any,
                "checksumMd5": checksumMd5 as Any,
                "checksumXxhash64": checksumXxhash64 as Any,
                "checksumXxhash3": checksumXxhash3 as Any,
                "checksumXxhash128": checksumXxhash128 as Any,
                "checksumType": checksumType as Any,
                "eTag": eTag as Any,
                "missingMeta": missingMeta as Any,
                "versionId": versionId as Any,
                "cacheControl": cacheControl as Any,
                "contentDisposition": contentDisposition as Any,
                "contentEncoding": contentEncoding as Any,
                "contentLanguage": contentLanguage as Any,
                "contentRange": contentRange as Any,
                "expires": expires as Any,
                "websiteRedirectLocation": websiteRedirectLocation as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "storageClass": storageClass as Any,
                "requestCharged": requestCharged as Any,
                "replicationStatus": replicationStatus as Any,
                "partsCount": partsCount as Any,
                "tagCount": tagCount as Any,
                "objectLockMode": objectLockMode as Any,
                "objectLockRetainUntilDate": objectLockRetainUntilDate as Any,
                "objectLockLegalHoldStatus": objectLockLegalHoldStatus as Any,
                "objectLockEventHold": objectLockEventHold as Any,
                "objectLockEventHoldDurationDays": objectLockEventHoldDurationDays as Any,
                "objectLockEventHoldDurationYears": objectLockEventHoldDurationYears as Any,
                "contentType": contentType as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts.API.Reply.ListObjectsHeaders {
    public static var names: [String] { ["x-amz-request-charged"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestCharged: values.requestCharged)
    }

    public var values: Values { .init(requestCharged: requestCharged) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.ListObjectsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-charged")
        public var requestCharged: String?

        public init(requestCharged: String? = nil) {
            self.requestCharged = requestCharged
        }
    }
}

extension AmazonS3Contracts.API.Reply.CreateBucketHeaders {
    public static var names: [String] { ["Location", "x-amz-bucket-arn"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location, bucketArn: values.bucketArn)
    }

    public var values: Values { .init(location: location, bucketArn: bucketArn) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.CreateBucketHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?
        @Named("x-amz-bucket-arn")
        public var bucketArn: String?

        public init(location: String? = nil, bucketArn: String? = nil) {
            self.location = location
            self.bucketArn = bucketArn
        }
    }
}

extension AmazonS3Contracts.API.Reply.HeadBucketHeaders.Values.BucketLocationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AvailabilityZone": .availabilityZone
            case "LocalZone": .localZone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .availabilityZone: "AvailabilityZone"
        case .localZone: "LocalZone"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts.API.Reply.HeadBucketHeaders.Values {
    public enum BucketLocationType: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case availabilityZone
        case localZone
        case other(String)
    }
}

extension AmazonS3Contracts.API.Reply.HeadBucketHeaders {
    public static var names: [String] { ["x-amz-bucket-arn", "x-amz-bucket-location-type", "x-amz-bucket-location-name", "x-amz-bucket-region", "x-amz-access-point-alias"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            bucketArn: values.bucketArn,
            bucketLocationType: values.bucketLocationType,
            bucketLocationName: values.bucketLocationName,
            bucketRegion: values.bucketRegion,
            accessPointAlias: values.accessPointAlias
        )
    }

    public var values: Values {
        .init(bucketArn: bucketArn, bucketLocationType: bucketLocationType, bucketLocationName: bucketLocationName, bucketRegion: bucketRegion, accessPointAlias: accessPointAlias)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts.API.Reply.HeadBucketHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-bucket-arn")
        public var bucketArn: String?
        @Named("x-amz-bucket-location-type")
        public var bucketLocationType: AmazonS3Contracts.API.Reply.HeadBucketHeaders.Values.BucketLocationType?
        @Named("x-amz-bucket-location-name")
        public var bucketLocationName: String?
        @Named("x-amz-bucket-region")
        public var bucketRegion: String?
        @Named("x-amz-access-point-alias")
        public var accessPointAlias: Bool?

        public init(
            bucketArn: String? = nil,
            bucketLocationType: AmazonS3Contracts.API.Reply.HeadBucketHeaders.Values.BucketLocationType? = nil,
            bucketLocationName: String? = nil,
            bucketRegion: String? = nil,
            accessPointAlias: Bool? = nil
        ) {
            self.bucketArn = bucketArn
            self.bucketLocationType = bucketLocationType
            self.bucketLocationName = bucketLocationName
            self.bucketRegion = bucketRegion
            self.accessPointAlias = accessPointAlias
        }
    }
}

extension AmazonS3Contracts.API {
    public typealias ObjectLambda = AmazonS3Contracts1.ObjectLambda
}

extension AmazonS3Contracts.API {
    public typealias Request = AmazonS3Contracts1.Request
}
