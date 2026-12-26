#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_S3
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonS3Contracts.API.AbortMultipartUpload.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.AbortMultipartUpload.route) }
            Self.record("AmazonS3Contracts.API.CopyObject.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.CopyObject.route) }
            Self.record("AmazonS3Contracts.API.GetBucketMetadataConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketMetadataConfiguration.route) }
            Self.record("AmazonS3Contracts.API.CreateBucketMetadataConfiguration.route", expected: 2) { Benchmark.consume(AmazonS3Contracts.API.CreateBucketMetadataConfiguration.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketMetadataConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketMetadataConfiguration.route) }
            Self.record("AmazonS3Contracts.API.GetBucketMetadataTableConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketMetadataTableConfiguration.route) }
            Self.record("AmazonS3Contracts.API.CreateBucketMetadataTableConfiguration.route", expected: 2) { Benchmark.consume(AmazonS3Contracts.API.CreateBucketMetadataTableConfiguration.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketMetadataTableConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketMetadataTableConfiguration.route) }
            Self.record("AmazonS3Contracts.API.CreateMultipartUpload.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.CreateMultipartUpload.route) }
            Self.record("AmazonS3Contracts.API.CreateSession.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.CreateSession.route) }
            Self.record("AmazonS3Contracts.API.PutBucketAnalyticsConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketAnalyticsConfiguration.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketAnalyticsConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketAnalyticsConfiguration.route) }
            Self.record("AmazonS3Contracts.API.GetBucketCors.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketCors.route) }
            Self.record("AmazonS3Contracts.API.PutBucketCors.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketCors.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketCors.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketCors.route) }
            Self.record("AmazonS3Contracts.API.GetBucketEncryption.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketEncryption.route) }
            Self.record("AmazonS3Contracts.API.PutBucketEncryption.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketEncryption.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketEncryption.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketEncryption.route) }
            Self.record("AmazonS3Contracts.API.PutBucketIntelligentTieringConfiguration.route", expected: 1) {
                Benchmark.consume(AmazonS3Contracts.API.PutBucketIntelligentTieringConfiguration.route)
            }
            Self.record("AmazonS3Contracts.API.DeleteBucketIntelligentTieringConfiguration.route", expected: 1) {
                Benchmark.consume(AmazonS3Contracts.API.DeleteBucketIntelligentTieringConfiguration.route)
            }
            Self.record("AmazonS3Contracts.API.PutBucketInventoryConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketInventoryConfiguration.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketInventoryConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketInventoryConfiguration.route) }
            Self.record("AmazonS3Contracts.API.GetBucketLifecycleConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketLifecycleConfiguration.route) }
            Self.record("AmazonS3Contracts.API.PutBucketLifecycleConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketLifecycleConfiguration.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketLifecycle.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketLifecycle.route) }
            Self.record("AmazonS3Contracts.API.PutBucketMetricsConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketMetricsConfiguration.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketMetricsConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketMetricsConfiguration.route) }
            Self.record("AmazonS3Contracts.API.GetBucketOwnershipControls.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketOwnershipControls.route) }
            Self.record("AmazonS3Contracts.API.PutBucketOwnershipControls.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketOwnershipControls.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketOwnershipControls.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketOwnershipControls.route) }
            Self.record("AmazonS3Contracts.API.GetBucketPolicy.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketPolicy.route) }
            Self.record("AmazonS3Contracts.API.PutBucketPolicy.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketPolicy.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketPolicy.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketPolicy.route) }
            Self.record("AmazonS3Contracts.API.GetBucketReplication.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketReplication.route) }
            Self.record("AmazonS3Contracts.API.PutBucketReplication.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketReplication.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketReplication.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketReplication.route) }
            Self.record("AmazonS3Contracts.API.GetBucketTagging.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketTagging.route) }
            Self.record("AmazonS3Contracts.API.PutBucketTagging.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketTagging.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketTagging.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketTagging.route) }
            Self.record("AmazonS3Contracts.API.GetBucketWebsite.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketWebsite.route) }
            Self.record("AmazonS3Contracts.API.PutBucketWebsite.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketWebsite.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucketWebsite.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucketWebsite.route) }
            Self.record("AmazonS3Contracts.API.DeleteObject.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteObject.route) }
            Self.record("AmazonS3Contracts.API.PutObjectAnnotation.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutObjectAnnotation.route) }
            Self.record("AmazonS3Contracts.API.DeleteObjectAnnotation.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteObjectAnnotation.route) }
            Self.record("AmazonS3Contracts.API.GetObjectTagging.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetObjectTagging.route) }
            Self.record("AmazonS3Contracts.API.PutObjectTagging.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutObjectTagging.route) }
            Self.record("AmazonS3Contracts.API.DeleteObjectTagging.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteObjectTagging.route) }
            Self.record("AmazonS3Contracts.API.DeleteObjects.route", expected: 2) { Benchmark.consume(AmazonS3Contracts.API.DeleteObjects.route) }
            Self.record("AmazonS3Contracts.API.GetPublicAccessBlock.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetPublicAccessBlock.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AmazonS3Contracts.API.PutPublicAccessBlock.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutPublicAccessBlock.route) }
            Self.record("AmazonS3Contracts.API.DeletePublicAccessBlock.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeletePublicAccessBlock.route) }
            Self.record("AmazonS3Contracts.API.GetBucketAbac.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketAbac.route) }
            Self.record("AmazonS3Contracts.API.PutBucketAbac.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketAbac.route) }
            Self.record("AmazonS3Contracts.API.GetBucketAccelerateConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketAccelerateConfiguration.route) }
            Self.record("AmazonS3Contracts.API.PutBucketAccelerateConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketAccelerateConfiguration.route) }
            Self.record("AmazonS3Contracts.API.GetBucketAcl.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketAcl.route) }
            Self.record("AmazonS3Contracts.API.PutBucketAcl.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketAcl.route) }
            Self.record("AmazonS3Contracts.API.GetBucketAnalyticsConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketAnalyticsConfiguration.route) }
            Self.record("AmazonS3Contracts.API.GetBucketDefaultStorageClass.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketDefaultStorageClass.route) }
            Self.record("AmazonS3Contracts.API.PutBucketDefaultStorageClass.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketDefaultStorageClass.route) }
            Self.record("AmazonS3Contracts.API.GetBucketIntelligentTieringConfiguration.route", expected: 1) {
                Benchmark.consume(AmazonS3Contracts.API.GetBucketIntelligentTieringConfiguration.route)
            }
            Self.record("AmazonS3Contracts.API.GetBucketInventoryConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketInventoryConfiguration.route) }
            Self.record("AmazonS3Contracts.API.GetBucketLocation.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketLocation.route) }
            Self.record("AmazonS3Contracts.API.GetBucketLogging.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketLogging.route) }
            Self.record("AmazonS3Contracts.API.PutBucketLogging.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketLogging.route) }
            Self.record("AmazonS3Contracts.API.GetBucketMetricsConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketMetricsConfiguration.route) }
            Self.record("AmazonS3Contracts.API.GetBucketNotificationConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketNotificationConfiguration.route) }
            Self.record("AmazonS3Contracts.API.PutBucketNotificationConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketNotificationConfiguration.route) }
            Self.record("AmazonS3Contracts.API.GetBucketPolicyStatus.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketPolicyStatus.route) }
            Self.record("AmazonS3Contracts.API.GetBucketRequestPayment.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketRequestPayment.route) }
            Self.record("AmazonS3Contracts.API.PutBucketRequestPayment.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketRequestPayment.route) }
            Self.record("AmazonS3Contracts.API.GetBucketVersioning.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetBucketVersioning.route) }
            Self.record("AmazonS3Contracts.API.PutBucketVersioning.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutBucketVersioning.route) }
            Self.record("AmazonS3Contracts.API.GetObject.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetObject.route) }
            Self.record("AmazonS3Contracts.API.GetObjectAcl.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetObjectAcl.route) }
            Self.record("AmazonS3Contracts.API.PutObjectAcl.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutObjectAcl.route) }
            Self.record("AmazonS3Contracts.API.GetObjectAnnotation.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetObjectAnnotation.route) }
            Self.record("AmazonS3Contracts.API.GetObjectAttributes.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetObjectAttributes.route) }
            Self.record("AmazonS3Contracts.API.GetObjectLegalHold.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetObjectLegalHold.route) }
            Self.record("AmazonS3Contracts.API.PutObjectLegalHold.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutObjectLegalHold.route) }
            Self.record("AmazonS3Contracts.API.GetObjectLockConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetObjectLockConfiguration.route) }
            Self.record("AmazonS3Contracts.API.PutObjectLockConfiguration.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutObjectLockConfiguration.route) }
            Self.record("AmazonS3Contracts.API.GetObjectRetention.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetObjectRetention.route) }
            Self.record("AmazonS3Contracts.API.PutObjectRetention.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutObjectRetention.route) }
            Self.record("AmazonS3Contracts.API.GetObjectTorrent.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetObjectTorrent.route) }
            Self.record("AmazonS3Contracts.API.GetPart.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.GetPart.route) }
            Self.record("AmazonS3Contracts.API.ListBucketAnalyticsConfigurations.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.ListBucketAnalyticsConfigurations.route) }
            Self.record("AmazonS3Contracts.API.ListBucketIntelligentTieringConfigurations.route", expected: 1) {
                Benchmark.consume(AmazonS3Contracts.API.ListBucketIntelligentTieringConfigurations.route)
            }
            Self.record("AmazonS3Contracts.API.ListBucketInventoryConfigurations.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.ListBucketInventoryConfigurations.route) }
            Self.record("AmazonS3Contracts.API.ListBucketMetricsConfigurations.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.ListBucketMetricsConfigurations.route) }
            Self.record("AmazonS3Contracts.API.ListBuckets.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.ListBuckets.route) }
            Self.record("AmazonS3Contracts.API.ListDirectoryBuckets.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.ListDirectoryBuckets.route) }
            Self.record("AmazonS3Contracts.API.ListMultipartUploads.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.ListMultipartUploads.route) }
            Self.record("AmazonS3Contracts.API.ListObjectAnnotations.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.ListObjectAnnotations.route) }
            Self.record("AmazonS3Contracts.API.ListObjectVersions.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.ListObjectVersions.route) }
            Self.record("AmazonS3Contracts.API.ListObjectsV2.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.ListObjectsV2.route) }
            Self.record("AmazonS3Contracts.API.ListParts.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.ListParts.route) }
            Self.record("AmazonS3Contracts.API.PutObject.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.PutObject.route) }
            Self.record("AmazonS3Contracts.API.RenameObject.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.RenameObject.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("AmazonS3Contracts.API.RestoreObject.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.RestoreObject.route) }
            Self.record("AmazonS3Contracts.API.SelectObjectContent.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.SelectObjectContent.route) }
            Self.record("AmazonS3Contracts.API.UpdateBucketMetadataAnnotationTableConfiguration.route", expected: 1) {
                Benchmark.consume(AmazonS3Contracts.API.UpdateBucketMetadataAnnotationTableConfiguration.route)
            }
            Self.record("AmazonS3Contracts.API.UpdateBucketMetadataInventoryTableConfiguration.route", expected: 1) {
                Benchmark.consume(AmazonS3Contracts.API.UpdateBucketMetadataInventoryTableConfiguration.route)
            }
            Self.record("AmazonS3Contracts.API.UpdateBucketMetadataJournalTableConfiguration.route", expected: 1) {
                Benchmark.consume(AmazonS3Contracts.API.UpdateBucketMetadataJournalTableConfiguration.route)
            }
            Self.record("AmazonS3Contracts.API.UpdateObjectEncryption.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.UpdateObjectEncryption.route) }
            Self.record("AmazonS3Contracts.API.UploadPart.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.UploadPart.route) }
            Self.record("AmazonS3Contracts.API.UploadPartCopy.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.UploadPartCopy.route) }
            Self.record("AmazonS3Contracts.API.CompleteMultipartUpload.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.CompleteMultipartUpload.route) }
            Self.record("AmazonS3Contracts.API.HeadObject.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.HeadObject.route) }
            Self.record("AmazonS3Contracts.API.ListObjects.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.ListObjects.route) }
            Self.record("AmazonS3Contracts.API.CreateBucket.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.CreateBucket.route) }
            Self.record("AmazonS3Contracts.API.DeleteBucket.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.DeleteBucket.route) }
            Self.record("AmazonS3Contracts.API.HeadBucket.route", expected: 1) { Benchmark.consume(AmazonS3Contracts.API.HeadBucket.route) }
        }
    }
#endif
