# amazon-s3

Amazon S3's API as one typed interface: each call is one value, printed as a signed request and read back.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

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

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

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

## Operations

### `AmazonS3Contracts.API`

- `abortMultipartUpload(bucket:key:_:_:)`: `DELETE /`
- `copyObject(bucket:key:_:)`: `PUT /`
- `getBucketMetadataConfiguration(bucket:_:)`: `GET /`
- `createBucketMetadataConfiguration(bucket:_:_:)`: `POST /`
- `deleteBucketMetadataConfiguration(bucket:_:)`: `DELETE /`
- `getBucketMetadataTableConfiguration(bucket:_:)`: `GET /`
- `createBucketMetadataTableConfiguration(bucket:_:_:)`: `POST /`
- `deleteBucketMetadataTableConfiguration(bucket:_:)`: `DELETE /`
- `createMultipartUpload(bucket:key:_:)`: `POST /`
- `createSession(bucket:_:)`: `GET /`
- `putBucketAnalyticsConfiguration(bucket:_:_:_:)`: `PUT /`
- `deleteBucketAnalyticsConfiguration(bucket:_:_:)`: `DELETE /`
- `getBucketCors(bucket:_:)`: `GET /`
- `putBucketCors(bucket:_:_:)`: `PUT /`
- `deleteBucketCors(bucket:_:)`: `DELETE /`
- `getBucketEncryption(bucket:_:)`: `GET /`
- `putBucketEncryption(bucket:_:_:)`: `PUT /`
- `deleteBucketEncryption(bucket:_:)`: `DELETE /`
- `putBucketIntelligentTieringConfiguration(bucket:_:_:_:)`: `PUT /`
- `deleteBucketIntelligentTieringConfiguration(bucket:_:_:)`: `DELETE /`
- `putBucketInventoryConfiguration(bucket:_:_:_:)`: `PUT /`
- `deleteBucketInventoryConfiguration(bucket:_:_:)`: `DELETE /`
- `getBucketLifecycleConfiguration(bucket:_:)`: `GET /`
- `putBucketLifecycleConfiguration(bucket:_:_:)`: `PUT /`
- `deleteBucketLifecycle(bucket:_:)`: `DELETE /`
- `putBucketMetricsConfiguration(bucket:_:_:_:)`: `PUT /`
- `deleteBucketMetricsConfiguration(bucket:_:_:)`: `DELETE /`
- `getBucketOwnershipControls(bucket:_:)`: `GET /`
- `putBucketOwnershipControls(bucket:_:_:)`: `PUT /`
- `deleteBucketOwnershipControls(bucket:_:)`: `DELETE /`
- `getBucketPolicy(bucket:_:)`: `GET /`
- `putBucketPolicy(bucket:_:_:)`: `PUT /`
- `deleteBucketPolicy(bucket:_:)`: `DELETE /`
- `getBucketReplication(bucket:_:)`: `GET /`
- `putBucketReplication(bucket:_:_:)`: `PUT /`
- `deleteBucketReplication(bucket:_:)`: `DELETE /`
- `getBucketTagging(bucket:_:)`: `GET /`
- `putBucketTagging(bucket:_:_:)`: `PUT /`
- `deleteBucketTagging(bucket:_:)`: `DELETE /`
- `getBucketWebsite(bucket:_:)`: `GET /`
- `putBucketWebsite(bucket:_:_:)`: `PUT /`
- `deleteBucketWebsite(bucket:_:)`: `DELETE /`
- `deleteObject(bucket:key:_:_:)`: `DELETE /`
- `putObjectAnnotation(bucket:key:_:_:_:)`: `PUT /`
- `deleteObjectAnnotation(bucket:key:_:_:)`: `DELETE /`
- `getObjectTagging(bucket:key:_:_:)`: `GET /`
- `putObjectTagging(bucket:key:_:_:_:)`: `PUT /`
- `deleteObjectTagging(bucket:key:_:_:)`: `DELETE /`
- `deleteObjects(bucket:_:_:)`: `POST /`
- `getPublicAccessBlock(bucket:_:)`: `GET /`
- `putPublicAccessBlock(bucket:_:_:)`: `PUT /`
- `deletePublicAccessBlock(bucket:_:)`: `DELETE /`
- `getBucketAbac(bucket:_:)`: `GET /`
- `putBucketAbac(bucket:_:_:)`: `PUT /`
- `getBucketAccelerateConfiguration(bucket:_:)`: `GET /`
- `putBucketAccelerateConfiguration(bucket:_:_:)`: `PUT /`
- `getBucketAcl(bucket:_:)`: `GET /`
- `putBucketAcl(bucket:_:_:)`: `PUT /`
- `getBucketAnalyticsConfiguration(bucket:_:_:)`: `GET /`
- `getBucketDefaultStorageClass(bucket:_:)`: `GET /`
- `putBucketDefaultStorageClass(bucket:_:_:)`: `PUT /`
- `getBucketIntelligentTieringConfiguration(bucket:_:_:)`: `GET /`
- `getBucketInventoryConfiguration(bucket:_:_:)`: `GET /`
- `getBucketLocation(bucket:_:)`: `GET /`
- `getBucketLogging(bucket:_:)`: `GET /`
- `putBucketLogging(bucket:_:_:)`: `PUT /`
- `getBucketMetricsConfiguration(bucket:_:_:)`: `GET /`
- `getBucketNotificationConfiguration(bucket:_:)`: `GET /`
- `putBucketNotificationConfiguration(bucket:_:_:)`: `PUT /`
- `getBucketPolicyStatus(bucket:_:)`: `GET /`
- `getBucketRequestPayment(bucket:_:)`: `GET /`
- `putBucketRequestPayment(bucket:_:_:)`: `PUT /`
- `getBucketVersioning(bucket:_:)`: `GET /`
- `putBucketVersioning(bucket:_:_:)`: `PUT /`
- `getObject(bucket:key:_:_:)`: `GET /`
- `getObjectAcl(bucket:key:_:_:)`: `GET /`
- `putObjectAcl(bucket:key:_:_:_:)`: `PUT /`
- `getObjectAnnotation(bucket:key:_:_:)`: `GET /`
- `getObjectAttributes(bucket:key:_:_:)`: `GET /`
- `getObjectLegalHold(bucket:key:_:_:)`: `GET /`
- `putObjectLegalHold(bucket:key:_:_:_:)`: `PUT /`
- `getObjectLockConfiguration(bucket:_:)`: `GET /`
- `putObjectLockConfiguration(bucket:_:_:)`: `PUT /`
- `getObjectRetention(bucket:key:_:_:)`: `GET /`
- `putObjectRetention(bucket:key:_:_:_:)`: `PUT /`
- `getObjectTorrent(bucket:key:_:)`: `GET /`
- `getPart(bucket:key:_:_:)`: `GET /`
- `listBucketAnalyticsConfigurations(bucket:_:_:)`: `GET /`
- `listBucketIntelligentTieringConfigurations(bucket:_:_:)`: `GET /`
- `listBucketInventoryConfigurations(bucket:_:_:)`: `GET /`
- `listBucketMetricsConfigurations(bucket:_:_:)`: `GET /`
- `listBuckets(_:)`: `GET /`
- `listDirectoryBuckets(_:)`: `GET /`
- `listMultipartUploads(bucket:_:_:)`: `GET /`
- `listObjectAnnotations(bucket:key:_:_:)`: `GET /`
- `listObjectVersions(bucket:_:_:)`: `GET /`
- `listObjectsV2(bucket:_:_:)`: `GET /`
- `listParts(bucket:key:_:_:)`: `GET /`
- `putObject(bucket:key:_:_:)`: `PUT /`
- `renameObject(bucket:key:_:)`: `PUT /`
- `restoreObject(bucket:key:_:_:_:)`: `POST /`
- `selectObjectContent(bucket:key:_:_:)`: `POST /`
- `updateBucketMetadataAnnotationTableConfiguration(bucket:_:_:)`: `PUT /`
- `updateBucketMetadataInventoryTableConfiguration(bucket:_:_:)`: `PUT /`
- `updateBucketMetadataJournalTableConfiguration(bucket:_:_:)`: `PUT /`
- `updateObjectEncryption(bucket:key:_:_:_:)`: `PUT /`
- `uploadPart(bucket:key:_:_:_:)`: `PUT /`
- `uploadPartCopy(bucket:key:_:_:)`: `PUT /`
- `completeMultipartUpload(bucket:key:_:_:_:)`: `POST /`
- `headObject(bucket:key:_:_:)`: `HEAD /`
- `listObjects(bucket:_:_:)`: `GET /`
- `createBucket(bucket:_:_:)`: `PUT /`
- `deleteBucket(bucket:_:)`: `DELETE /`
- `headBucket(bucket:_:)`: `HEAD /`

### `AmazonS3Contracts1.ObjectLambda`

- `writeGetObjectResponse(_:_:)`: `POST /`

## Laws

- `Amazon.S3.API.Laws.reads(_:)`

## Left out

- The addresses of Amazon's other partitions (China, GovCloud), of access points and of directory buckets (S3 Express): give `Amazon.S3.Address(host:region:style:)` a host of your own.
- Signature Version 4A, which some calls of the model also allow: requests are signed with Version 4.
- A key with a part `.` or `..`, and an empty bucket or key: the call throws and sends nothing, because on its way such an address leads to another object, or to the bucket itself.
- A stream of an object's bytes: `getObject` and `putObject` hold them whole. A client of `Amazon.S3.client` streams with `stream(_:)` and `stream(uploading:)` of http-client, signed.
- The token that Amazon's own clients make for `renameObject` (`clientToken`): give one, or Amazon takes a repeated call as a new one.
- Checksums of an object: give one in the headers. The calls that Amazon refuses without a checksum, such as `deleteObjects`, get one from `Amazon.S3.client`.
- The members Amazon adds to some refusals beside the code, the message and the request's id: `Amazon.S3.Failure.Reason` does not hold them.

## Notice

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, 115 operations, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/2db75858fb106a3570a7f936172e785c7b2f12c1/models/s3/service/2006-03-01/s3-2006-03-01.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.

`swift run --traits Generator "Amazon S3 Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.S3.client(of:credential:now:over:)` signs each call. A bucket stands in the host of its address (`films.s3.eu-west-1.amazonaws.com`) where the address has the style `.bucket` and a host can hold the bucket's name, and else in the path. `copyObject`, `uploadPartCopy` and `completeMultipartUpload` throw where Amazon answers with status 200 and an error.
