# amazon-s3

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

Amazon S3's API as one typed interface: each call is one value, printed as a signed request and read back.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-s3", branch: "main")`
- `.product(name: "Amazon S3", package: "amazon-s3")`
- `.product(name: "Amazon S3 HTTP Client", package: "amazon-s3")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon S3 Test Support", package: "amazon-s3")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

Module `XML` here has the same name as the one of apple/swift-mmio, and no alias is known to build both into one app.

## Products

- `Amazon S3` (library)
- `Amazon S3 HTTP Client` (library)
- `Amazon S3 Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Amazon_S3

- `Amazon.S3.API` (typealias)
- `Amazon.S3.Address` (struct)
- `Amazon.S3.Address.Style` (enum)
- `Amazon.S3.Link` (struct)
- `Amazon.S3.Path` (struct)
- `Amazon.S3.Path.Bucket` (struct)
- `Amazon.S3.Path.Object` (struct)
- `Amazon.S3.Path.ObjectLambda` (struct)
- `Amazon.S3.Range` (struct)
- `Amazon.S3.Source` (struct)
- `Amazon.S3.Ticket` (struct)
- `Amazon.S3.Upload` (struct)
- `AmazonS3Contracts` (enum)
- `AmazonS3Contracts.API` (struct)
- `AmazonS3Contracts.API.Interface` (protocol)
- `AmazonS3Contracts.API.ObjectLambda` (typealias)
- `AmazonS3Contracts.API.Reply` (enum)
- `AmazonS3Contracts.API.Reply.AbortMultipartUploadHeaders` (struct)
- `AmazonS3Contracts.API.Reply.AbortMultipartUploadHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders` (struct)
- `AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders.Values.ServerSideEncryption` (enum)
- `AmazonS3Contracts.API.Reply.CopyObjectHeaders` (struct)
- `AmazonS3Contracts.API.Reply.CopyObjectHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.CopyObjectHeaders.Values.ServerSideEncryption` (enum)
- `AmazonS3Contracts.API.Reply.CreateBucketHeaders` (struct)
- `AmazonS3Contracts.API.Reply.CreateBucketHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders` (struct)
- `AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ChecksumAlgorithm` (enum)
- `AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ChecksumType` (enum)
- `AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.ServerSideEncryption` (enum)
- `AmazonS3Contracts.API.Reply.CreateSessionHeaders` (struct)
- `AmazonS3Contracts.API.Reply.CreateSessionHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.CreateSessionHeaders.Values.ServerSideEncryption` (enum)
- `AmazonS3Contracts.API.Reply.DeleteObjectAnnotationHeaders` (struct)
- `AmazonS3Contracts.API.Reply.DeleteObjectAnnotationHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.DeleteObjectHeaders` (struct)
- `AmazonS3Contracts.API.Reply.DeleteObjectHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.DeleteObjectTaggingHeaders` (struct)
- `AmazonS3Contracts.API.Reply.DeleteObjectTaggingHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.DeleteObjectsHeaders` (struct)
- `AmazonS3Contracts.API.Reply.DeleteObjectsHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.GetBucketAccelerateConfigurationHeaders` (struct)
- `AmazonS3Contracts.API.Reply.GetBucketAccelerateConfigurationHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders` (struct)
- `AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.GetBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize` (enum)
- `AmazonS3Contracts.API.Reply.GetBucketLocation` (enum)
- `AmazonS3Contracts.API.Reply.GetObjectAclHeaders` (struct)
- `AmazonS3Contracts.API.Reply.GetObjectAclHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders` (struct)
- `AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ChecksumType` (enum)
- `AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ReplicationStatus` (enum)
- `AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders.Values.ServerSideEncryption` (enum)
- `AmazonS3Contracts.API.Reply.GetObjectAttributesHeaders` (struct)
- `AmazonS3Contracts.API.Reply.GetObjectAttributesHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.GetObjectHeaders` (struct)
- `AmazonS3Contracts.API.Reply.GetObjectHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ChecksumType` (enum)
- `AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockEventHold` (enum)
- `AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockLegalHoldStatus` (enum)
- `AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ObjectLockMode` (enum)
- `AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ReplicationStatus` (enum)
- `AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.ServerSideEncryption` (enum)
- `AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.StorageClass` (enum)
- `AmazonS3Contracts.API.Reply.GetObjectTaggingHeaders` (struct)
- `AmazonS3Contracts.API.Reply.GetObjectTaggingHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.GetObjectTorrentHeaders` (struct)
- `AmazonS3Contracts.API.Reply.GetObjectTorrentHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.GetPartHeaders` (struct)
- `AmazonS3Contracts.API.Reply.GetPartHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.GetPartHeaders.Values.MultipartUploadStatus` (enum)
- `AmazonS3Contracts.API.Reply.GetPartHeaders.Values.ServerSideEncryption` (enum)
- `AmazonS3Contracts.API.Reply.GetPartHeaders.Values.StorageClass` (enum)
- `AmazonS3Contracts.API.Reply.HeadBucketHeaders` (struct)
- `AmazonS3Contracts.API.Reply.HeadBucketHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.HeadBucketHeaders.Values.BucketLocationType` (enum)
- `AmazonS3Contracts.API.Reply.HeadObjectHeaders` (struct)
- `AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ArchiveStatus` (enum)
- `AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ChecksumType` (enum)
- `AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockEventHold` (enum)
- `AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockLegalHoldStatus` (enum)
- `AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ObjectLockMode` (enum)
- `AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ReplicationStatus` (enum)
- `AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.ServerSideEncryption` (enum)
- `AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.StorageClass` (enum)
- `AmazonS3Contracts.API.Reply.ListMultipartUploadsHeaders` (struct)
- `AmazonS3Contracts.API.Reply.ListMultipartUploadsHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.ListObjectAnnotationsHeaders` (struct)
- `AmazonS3Contracts.API.Reply.ListObjectAnnotationsHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.ListObjectVersionsHeaders` (struct)
- `AmazonS3Contracts.API.Reply.ListObjectVersionsHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.ListObjectsHeaders` (struct)
- `AmazonS3Contracts.API.Reply.ListObjectsHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.ListObjectsV2Headers` (struct)
- `AmazonS3Contracts.API.Reply.ListObjectsV2Headers.Values` (struct)
- `AmazonS3Contracts.API.Reply.ListPartsHeaders` (struct)
- `AmazonS3Contracts.API.Reply.ListPartsHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders` (struct)
- `AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.PutBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize` (enum)
- `AmazonS3Contracts.API.Reply.PutObjectAclHeaders` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectAclHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values.ChecksumType` (enum)
- `AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders.Values.ServerSideEncryption` (enum)
- `AmazonS3Contracts.API.Reply.PutObjectHeaders` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.ChecksumType` (enum)
- `AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.ServerSideEncryption` (enum)
- `AmazonS3Contracts.API.Reply.PutObjectLegalHoldHeaders` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectLegalHoldHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectLockConfigurationHeaders` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectLockConfigurationHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectRetentionHeaders` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectRetentionHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectTaggingHeaders` (struct)
- `AmazonS3Contracts.API.Reply.PutObjectTaggingHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.RestoreObjectHeaders` (struct)
- `AmazonS3Contracts.API.Reply.RestoreObjectHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.UpdateObjectEncryptionHeaders` (struct)
- `AmazonS3Contracts.API.Reply.UpdateObjectEncryptionHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.UploadPartCopyHeaders` (struct)
- `AmazonS3Contracts.API.Reply.UploadPartCopyHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.UploadPartCopyHeaders.Values.ServerSideEncryption` (enum)
- `AmazonS3Contracts.API.Reply.UploadPartHeaders` (struct)
- `AmazonS3Contracts.API.Reply.UploadPartHeaders.Values` (struct)
- `AmazonS3Contracts.API.Reply.UploadPartHeaders.Values.ServerSideEncryption` (enum)
- `AmazonS3Contracts.API.Request` (typealias)
- `AmazonS3Contracts.API.SelectObjectContent.Part` (typealias)

### Amazon_S3_Contracts_1

- `387` (generated declarations)

### Amazon_S3_Test_Support

- `Amazon.S3.Holding` (class)
- `AmazonS3Contracts.API.Laws` (enum)

### Amazon_S3_Types

- `270` (generated declarations)

## Operations

### `AmazonS3Contracts.API`

- `abortMultipartUpload(bucket:key:_:_:)`: `DELETE /{bucket}/{key}?x-id=AbortMultipartUpload`
- `copyObject(bucket:key:_:)`: `PUT /{bucket}/{key}?x-id=CopyObject`
- `getBucketMetadataConfiguration(bucket:_:)`: `GET /{bucket}?metadataConfiguration`
- `createBucketMetadataConfiguration(bucket:_:_:)`: `POST /{bucket}?metadataConfiguration`
- `deleteBucketMetadataConfiguration(bucket:_:)`: `DELETE /{bucket}?metadataConfiguration`
- `getBucketMetadataTableConfiguration(bucket:_:)`: `GET /{bucket}?metadataTable`
- `createBucketMetadataTableConfiguration(bucket:_:_:)`: `POST /{bucket}?metadataTable`
- `deleteBucketMetadataTableConfiguration(bucket:_:)`: `DELETE /{bucket}?metadataTable`
- `createMultipartUpload(bucket:key:_:)`: `POST /{bucket}/{key}?uploads`
- `createSession(bucket:_:)`: `GET /{bucket}?session`
- `putBucketAnalyticsConfiguration(bucket:_:_:_:)`: `PUT /{bucket}?analytics`
- `deleteBucketAnalyticsConfiguration(bucket:_:_:)`: `DELETE /{bucket}?analytics`
- `getBucketCors(bucket:_:)`: `GET /{bucket}?cors`
- `putBucketCors(bucket:_:_:)`: `PUT /{bucket}?cors`
- `deleteBucketCors(bucket:_:)`: `DELETE /{bucket}?cors`
- `getBucketEncryption(bucket:_:)`: `GET /{bucket}?encryption`
- `putBucketEncryption(bucket:_:_:)`: `PUT /{bucket}?encryption`
- `deleteBucketEncryption(bucket:_:)`: `DELETE /{bucket}?encryption`
- `putBucketIntelligentTieringConfiguration(bucket:_:_:_:)`: `PUT /{bucket}?intelligent-tiering`
- `deleteBucketIntelligentTieringConfiguration(bucket:_:_:)`: `DELETE /{bucket}?intelligent-tiering`
- `putBucketInventoryConfiguration(bucket:_:_:_:)`: `PUT /{bucket}?inventory`
- `deleteBucketInventoryConfiguration(bucket:_:_:)`: `DELETE /{bucket}?inventory`
- `getBucketLifecycleConfiguration(bucket:_:)`: `GET /{bucket}?lifecycle`
- `putBucketLifecycleConfiguration(bucket:_:_:)`: `PUT /{bucket}?lifecycle`
- `deleteBucketLifecycle(bucket:_:)`: `DELETE /{bucket}?lifecycle`
- `putBucketMetricsConfiguration(bucket:_:_:_:)`: `PUT /{bucket}?metrics`
- `deleteBucketMetricsConfiguration(bucket:_:_:)`: `DELETE /{bucket}?metrics`
- `getBucketOwnershipControls(bucket:_:)`: `GET /{bucket}?ownershipControls`
- `putBucketOwnershipControls(bucket:_:_:)`: `PUT /{bucket}?ownershipControls`
- `deleteBucketOwnershipControls(bucket:_:)`: `DELETE /{bucket}?ownershipControls`
- `getBucketPolicy(bucket:_:)`: `GET /{bucket}?policy`
- `putBucketPolicy(bucket:_:_:)`: `PUT /{bucket}?policy`
- `deleteBucketPolicy(bucket:_:)`: `DELETE /{bucket}?policy`
- `getBucketReplication(bucket:_:)`: `GET /{bucket}?replication`
- `putBucketReplication(bucket:_:_:)`: `PUT /{bucket}?replication`
- `deleteBucketReplication(bucket:_:)`: `DELETE /{bucket}?replication`
- `getBucketTagging(bucket:_:)`: `GET /{bucket}?tagging`
- `putBucketTagging(bucket:_:_:)`: `PUT /{bucket}?tagging`
- `deleteBucketTagging(bucket:_:)`: `DELETE /{bucket}?tagging`
- `getBucketWebsite(bucket:_:)`: `GET /{bucket}?website`
- `putBucketWebsite(bucket:_:_:)`: `PUT /{bucket}?website`
- `deleteBucketWebsite(bucket:_:)`: `DELETE /{bucket}?website`
- `deleteObject(bucket:key:_:_:)`: `DELETE /{bucket}/{key}?x-id=DeleteObject`
- `putObjectAnnotation(bucket:key:_:_:_:)`: `PUT /{bucket}/{key}?annotation`
- `deleteObjectAnnotation(bucket:key:_:_:)`: `DELETE /{bucket}/{key}?annotation`
- `getObjectTagging(bucket:key:_:_:)`: `GET /{bucket}/{key}?tagging`
- `putObjectTagging(bucket:key:_:_:_:)`: `PUT /{bucket}/{key}?tagging`
- `deleteObjectTagging(bucket:key:_:_:)`: `DELETE /{bucket}/{key}?tagging`
- `deleteObjects(bucket:_:_:)`: `POST /{bucket}?delete`
- `getPublicAccessBlock(bucket:_:)`: `GET /{bucket}?publicAccessBlock`
- `putPublicAccessBlock(bucket:_:_:)`: `PUT /{bucket}?publicAccessBlock`
- `deletePublicAccessBlock(bucket:_:)`: `DELETE /{bucket}?publicAccessBlock`
- `getBucketAbac(bucket:_:)`: `GET /{bucket}?abac`
- `putBucketAbac(bucket:_:_:)`: `PUT /{bucket}?abac`
- `getBucketAccelerateConfiguration(bucket:_:)`: `GET /{bucket}?accelerate`
- `putBucketAccelerateConfiguration(bucket:_:_:)`: `PUT /{bucket}?accelerate`
- `getBucketAcl(bucket:_:)`: `GET /{bucket}?acl`
- `putBucketAcl(bucket:_:_:)`: `PUT /{bucket}?acl`
- `getBucketAnalyticsConfiguration(bucket:_:_:)`: `GET /{bucket}?analytics&x-id=GetBucketAnalyticsConfiguration`
- `getBucketDefaultStorageClass(bucket:_:)`: `GET /{bucket}?default-storage-class`
- `putBucketDefaultStorageClass(bucket:_:_:)`: `PUT /{bucket}?default-storage-class`
- `getBucketIntelligentTieringConfiguration(bucket:_:_:)`: `GET /{bucket}?intelligent-tiering&x-id=GetBucketIntelligentTieringConfiguration`
- `getBucketInventoryConfiguration(bucket:_:_:)`: `GET /{bucket}?inventory&x-id=GetBucketInventoryConfiguration`
- `getBucketLocation(bucket:_:)`: `GET /{bucket}?location`
- `getBucketLogging(bucket:_:)`: `GET /{bucket}?logging`
- `putBucketLogging(bucket:_:_:)`: `PUT /{bucket}?logging`
- `getBucketMetricsConfiguration(bucket:_:_:)`: `GET /{bucket}?metrics&x-id=GetBucketMetricsConfiguration`
- `getBucketNotificationConfiguration(bucket:_:)`: `GET /{bucket}?notification`
- `putBucketNotificationConfiguration(bucket:_:_:)`: `PUT /{bucket}?notification`
- `getBucketPolicyStatus(bucket:_:)`: `GET /{bucket}?policyStatus`
- `getBucketRequestPayment(bucket:_:)`: `GET /{bucket}?requestPayment`
- `putBucketRequestPayment(bucket:_:_:)`: `PUT /{bucket}?requestPayment`
- `getBucketVersioning(bucket:_:)`: `GET /{bucket}?versioning`
- `putBucketVersioning(bucket:_:_:)`: `PUT /{bucket}?versioning`
- `getObject(bucket:key:_:_:)`: `GET /{bucket}/{key}?x-id=GetObject`
- `getObjectAcl(bucket:key:_:_:)`: `GET /{bucket}/{key}?acl`
- `putObjectAcl(bucket:key:_:_:_:)`: `PUT /{bucket}/{key}?acl`
- `getObjectAnnotation(bucket:key:_:_:)`: `GET /{bucket}/{key}?annotation&x-id=GetObjectAnnotation`
- `getObjectAttributes(bucket:key:_:_:)`: `GET /{bucket}/{key}?attributes`
- `getObjectLegalHold(bucket:key:_:_:)`: `GET /{bucket}/{key}?legal-hold`
- `putObjectLegalHold(bucket:key:_:_:_:)`: `PUT /{bucket}/{key}?legal-hold`
- `getObjectLockConfiguration(bucket:_:)`: `GET /{bucket}?object-lock`
- `putObjectLockConfiguration(bucket:_:_:)`: `PUT /{bucket}?object-lock`
- `getObjectRetention(bucket:key:_:_:)`: `GET /{bucket}/{key}?retention`
- `putObjectRetention(bucket:key:_:_:_:)`: `PUT /{bucket}/{key}?retention`
- `getObjectTorrent(bucket:key:_:)`: `GET /{bucket}/{key}?torrent`
- `getPart(bucket:key:_:_:)`: `GET /{bucket}/{key}?part`
- `listBucketAnalyticsConfigurations(bucket:_:_:)`: `GET /{bucket}?analytics&x-id=ListBucketAnalyticsConfigurations`
- `listBucketIntelligentTieringConfigurations(bucket:_:_:)`: `GET /{bucket}?intelligent-tiering&x-id=ListBucketIntelligentTieringConfigurations`
- `listBucketInventoryConfigurations(bucket:_:_:)`: `GET /{bucket}?inventory&x-id=ListBucketInventoryConfigurations`
- `listBucketMetricsConfigurations(bucket:_:_:)`: `GET /{bucket}?metrics&x-id=ListBucketMetricsConfigurations`
- `listBuckets(_:)`: `GET /?x-id=ListBuckets`
- `listDirectoryBuckets(_:)`: `GET /?x-id=ListDirectoryBuckets`
- `listMultipartUploads(bucket:_:_:)`: `GET /{bucket}?uploads`
- `listObjectAnnotations(bucket:key:_:_:)`: `GET /{bucket}/{key}?annotation&x-id=ListObjectAnnotations`
- `listObjectVersions(bucket:_:_:)`: `GET /{bucket}?versions`
- `listObjectsV2(bucket:_:_:)`: `GET /{bucket}?list-type=2`
- `listParts(bucket:key:_:_:)`: `GET /{bucket}/{key}?x-id=ListParts`
- `putObject(bucket:key:_:_:)`: `PUT /{bucket}/{key}?x-id=PutObject`
- `renameObject(bucket:key:_:)`: `PUT /{bucket}/{key}?renameObject`
- `restoreObject(bucket:key:_:_:_:)`: `POST /{bucket}/{key}?restore`
- `selectObjectContent(bucket:key:_:_:)`: `POST /{bucket}/{key}?select&select-type=2`
- `updateBucketMetadataAnnotationTableConfiguration(bucket:_:_:)`: `PUT /{bucket}?metadataAnnotationTable`
- `updateBucketMetadataInventoryTableConfiguration(bucket:_:_:)`: `PUT /{bucket}?metadataInventoryTable`
- `updateBucketMetadataJournalTableConfiguration(bucket:_:_:)`: `PUT /{bucket}?metadataJournalTable`
- `updateObjectEncryption(bucket:key:_:_:_:)`: `PUT /{bucket}/{key}?encryption`
- `uploadPart(bucket:key:_:_:_:)`: `PUT /{bucket}/{key}?x-id=UploadPart`
- `uploadPartCopy(bucket:key:_:_:)`: `PUT /{bucket}/{key}?x-id=UploadPartCopy`
- `completeMultipartUpload(bucket:key:_:_:_:)`: `POST /{bucket}/{key}`
- `headObject(bucket:key:_:_:)`: `HEAD /{bucket}/{key}`
- `listObjects(bucket:_:_:)`: `GET /{bucket}`
- `createBucket(bucket:_:_:)`: `PUT /{bucket}`
- `deleteBucket(bucket:_:)`: `DELETE /{bucket}`
- `headBucket(bucket:_:)`: `HEAD /{bucket}`

### `AmazonS3Contracts1.ObjectLambda`

- `writeGetObjectResponse(_:_:)`: `POST //{x-amz-request-route}.s3-object-lambda.{region}.amazonaws.com/WriteGetObjectResponse`

## Laws

- `Amazon.S3.API.Laws.reads(_:)`

## Left out

- The addresses of Amazon's other partitions (China, GovCloud), of access points and of directory buckets (S3 Express): Give `Amazon.S3.Address(host:region:style:)` a host of your own.
- Signature Version 4A, which some calls of the model also allow: Requests are signed with Version 4.
- A key with a part `.` or `..`, and an empty bucket or key: The call throws and sends nothing, because on its way such an address leads to another object, or to the bucket itself.
- A stream of an object's bytes: `getObject` and `putObject` hold them whole; a client of `Amazon.S3.client` streams with `stream(_:)` and `stream(uploading:)` of http-client, signed.
- The token that Amazon's own clients make for `renameObject` (`clientToken`): Give one, or Amazon takes a repeated call as a new one.
- Checksums of an object: Give one in the headers; the calls that Amazon refuses without a checksum, such as `deleteObjects`, get one from `Amazon.S3.client`.
- The members Amazon adds to some refusals beside the code, the message and the request's id: `Amazon.S3.Failure.Reason` does not hold them.

## Notice

The notices of third-party material are in [NOTICE.md](NOTICE.md).
