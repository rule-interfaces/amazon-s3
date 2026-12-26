public import Amazon_S3_Contracts_1
public import Amazon_S3_Types
public import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_3339

extension Amazon.S3.Path {
    public struct Object: Sendable {
        package let contract: AmazonS3Contracts.API
        package let bucket: String
        package let key: String
    }
}

extension Amazon.S3.Path {
    public func object(_ bucket: String, _ key: String) -> Amazon.S3.Path.Object { .init(contract: contract, bucket: bucket, key: key) }
}

extension Amazon.S3.Path.Object {
    public func abortMultipartUpload(_ query: AmazonS3Contracts1.Request.AbortMultipartUploadQuery, _ headers: AmazonS3Contracts1.Request.AbortMultipartUploadHeaders) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.abortMultipartUpload(bucket: self.bucket, key: self.key, query, headers)
    }

    public func copyObject(
        copySource: String,
        acl: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.Acl? = nil,
        cacheControl: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ChecksumAlgorithm? = nil,
        contentDisposition: String? = nil,
        contentEncoding: String? = nil,
        contentLanguage: String? = nil,
        copySourceIfMatch: String? = nil,
        copySourceIfModifiedSince: String? = nil,
        copySourceIfNoneMatch: String? = nil,
        copySourceIfUnmodifiedSince: String? = nil,
        expires: String? = nil,
        grantFullControl: String? = nil,
        grantRead: String? = nil,
        grantReadAcp: String? = nil,
        grantWriteAcp: String? = nil,
        ifMatch: String? = nil,
        ifNoneMatch: String? = nil,
        metadataDirective: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.MetadataDirective? = nil,
        taggingDirective: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.TaggingDirective? = nil,
        annotationDirective: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.AnnotationDirective? = nil,
        serverSideEncryption: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ServerSideEncryption? = nil,
        storageClass: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.StorageClass? = nil,
        websiteRedirectLocation: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        sseKmsKeyId: String? = nil,
        sseKmsEncryptionContext: String? = nil,
        bucketKeyEnabled: Bool? = nil,
        copySourceSseCustomerAlgorithm: String? = nil,
        copySourceSseCustomerKey: String? = nil,
        copySourceSseCustomerKeyMd5: String? = nil,
        requestPayer: String? = nil,
        tagging: String? = nil,
        objectLockMode: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockMode? = nil,
        objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        objectLockLegalHoldStatus: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockLegalHoldStatus? = nil,
        objectLockEventHold: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockEventHold? = nil,
        objectLockEventHoldDurationDays: Int32? = nil,
        objectLockEventHoldDurationYears: Int32? = nil,
        expectedBucketOwner: String? = nil,
        expectedSourceBucketOwner: String? = nil,
        metadata: [String: String] = [:]
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.CopyObjectResult {
        try await self.contract.copyObject(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.CopyObjectHeaders(
                copySource: copySource,
                acl: acl,
                cacheControl: cacheControl,
                checksumAlgorithm: checksumAlgorithm,
                contentDisposition: contentDisposition,
                contentEncoding: contentEncoding,
                contentLanguage: contentLanguage,
                copySourceIfMatch: copySourceIfMatch,
                copySourceIfModifiedSince: copySourceIfModifiedSince,
                copySourceIfNoneMatch: copySourceIfNoneMatch,
                copySourceIfUnmodifiedSince: copySourceIfUnmodifiedSince,
                expires: expires,
                grantFullControl: grantFullControl,
                grantRead: grantRead,
                grantReadAcp: grantReadAcp,
                grantWriteAcp: grantWriteAcp,
                ifMatch: ifMatch,
                ifNoneMatch: ifNoneMatch,
                metadataDirective: metadataDirective,
                taggingDirective: taggingDirective,
                annotationDirective: annotationDirective,
                serverSideEncryption: serverSideEncryption,
                storageClass: storageClass,
                websiteRedirectLocation: websiteRedirectLocation,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                sseKmsKeyId: sseKmsKeyId,
                sseKmsEncryptionContext: sseKmsEncryptionContext,
                bucketKeyEnabled: bucketKeyEnabled,
                copySourceSseCustomerAlgorithm: copySourceSseCustomerAlgorithm,
                copySourceSseCustomerKey: copySourceSseCustomerKey,
                copySourceSseCustomerKeyMd5: copySourceSseCustomerKeyMd5,
                requestPayer: requestPayer,
                tagging: tagging,
                objectLockMode: objectLockMode,
                objectLockRetainUntilDate: objectLockRetainUntilDate,
                objectLockLegalHoldStatus: objectLockLegalHoldStatus,
                objectLockEventHold: objectLockEventHold,
                objectLockEventHoldDurationDays: objectLockEventHoldDurationDays,
                objectLockEventHoldDurationYears: objectLockEventHoldDurationYears,
                expectedBucketOwner: expectedBucketOwner,
                expectedSourceBucketOwner: expectedSourceBucketOwner,
                metadata: metadata
            )
        ).body
    }

    public func createMultipartUpload(
        acl: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.Acl? = nil,
        cacheControl: String? = nil,
        contentDisposition: String? = nil,
        contentEncoding: String? = nil,
        contentLanguage: String? = nil,
        expires: String? = nil,
        grantFullControl: String? = nil,
        grantRead: String? = nil,
        grantReadAcp: String? = nil,
        grantWriteAcp: String? = nil,
        serverSideEncryption: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ServerSideEncryption? = nil,
        storageClass: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.StorageClass? = nil,
        websiteRedirectLocation: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        sseKmsKeyId: String? = nil,
        sseKmsEncryptionContext: String? = nil,
        bucketKeyEnabled: Bool? = nil,
        requestPayer: String? = nil,
        tagging: String? = nil,
        objectLockMode: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockMode? = nil,
        objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        objectLockLegalHoldStatus: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockLegalHoldStatus? = nil,
        objectLockEventHold: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockEventHold? = nil,
        objectLockEventHoldDurationDays: Int32? = nil,
        objectLockEventHoldDurationYears: Int32? = nil,
        expectedBucketOwner: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ChecksumAlgorithm? = nil,
        checksumType: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ChecksumType? = nil,
        metadata: [String: String] = [:]
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.CreateMultipartUploadOutput {
        try await self.contract.createMultipartUpload(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.CreateMultipartUploadHeaders(
                acl: acl,
                cacheControl: cacheControl,
                contentDisposition: contentDisposition,
                contentEncoding: contentEncoding,
                contentLanguage: contentLanguage,
                expires: expires,
                grantFullControl: grantFullControl,
                grantRead: grantRead,
                grantReadAcp: grantReadAcp,
                grantWriteAcp: grantWriteAcp,
                serverSideEncryption: serverSideEncryption,
                storageClass: storageClass,
                websiteRedirectLocation: websiteRedirectLocation,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                sseKmsKeyId: sseKmsKeyId,
                sseKmsEncryptionContext: sseKmsEncryptionContext,
                bucketKeyEnabled: bucketKeyEnabled,
                requestPayer: requestPayer,
                tagging: tagging,
                objectLockMode: objectLockMode,
                objectLockRetainUntilDate: objectLockRetainUntilDate,
                objectLockLegalHoldStatus: objectLockLegalHoldStatus,
                objectLockEventHold: objectLockEventHold,
                objectLockEventHoldDurationDays: objectLockEventHoldDurationDays,
                objectLockEventHoldDurationYears: objectLockEventHoldDurationYears,
                expectedBucketOwner: expectedBucketOwner,
                checksumAlgorithm: checksumAlgorithm,
                checksumType: checksumType,
                metadata: metadata
            )
        ).body
    }

    public func deleteObject(_ query: AmazonS3Contracts1.Request.DeleteObjectQuery, _ headers: AmazonS3Contracts1.Request.DeleteObjectHeaders) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.deleteObject(bucket: self.bucket, key: self.key, query, headers)
    }

    public func putObjectAnnotation(
        _ query: AmazonS3Contracts1.Request.PutObjectAnnotationQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectAnnotationHeaders,
        _ request: [Byte]
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.PutObjectAnnotationOutput {
        try await self.contract.putObjectAnnotation(bucket: self.bucket, key: self.key, query, headers, request).body
    }

    public func deleteObjectAnnotation(
        _ query: AmazonS3Contracts1.Request.DeleteObjectAnnotationQuery,
        _ headers: AmazonS3Contracts1.Request.DeleteObjectAnnotationHeaders
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.deleteObjectAnnotation(bucket: self.bucket, key: self.key, query, headers)
    }

    public func getObjectTagging(
        _ query: AmazonS3Contracts1.Request.GetObjectTaggingQuery,
        _ headers: AmazonS3Contracts1.Request.GetObjectTaggingHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.GetObjectTaggingOutput {
        try await self.contract.getObjectTagging(bucket: self.bucket, key: self.key, query, headers).body
    }

    public func putObjectTagging(
        _ query: AmazonS3Contracts1.Request.PutObjectTaggingQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectTaggingHeaders,
        _ request: AmazonS3Contracts1.Request.PutObjectTagging
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.putObjectTagging(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func deleteObjectTagging(_ query: AmazonS3Contracts1.Request.DeleteObjectTaggingQuery, _ headers: AmazonS3Contracts1.Request.DeleteObjectTaggingHeaders) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.deleteObjectTagging(bucket: self.bucket, key: self.key, query, headers)
    }

    public func getObject(_ query: AmazonS3Contracts1.Request.GetObjectQuery, _ headers: AmazonS3Contracts1.Request.GetObjectHeaders) async throws(Amazon.S3.Failure) -> [Byte] {
        try await self.contract.getObject(bucket: self.bucket, key: self.key, query, headers).body
    }

    public func getObjectAcl(
        _ query: AmazonS3Contracts1.Request.GetObjectAclQuery,
        _ headers: AmazonS3Contracts1.Request.GetObjectAclHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.GetObjectAclOutput {
        try await self.contract.getObjectAcl(bucket: self.bucket, key: self.key, query, headers).body
    }

    public func putObjectAcl(
        _ query: AmazonS3Contracts1.Request.PutObjectAclQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectAclHeaders,
        _ request: Amazon.S3.AccessControlPolicy? = nil
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.putObjectAcl(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func getObjectAnnotation(
        _ query: AmazonS3Contracts1.Request.GetObjectAnnotationQuery,
        _ headers: AmazonS3Contracts1.Request.GetObjectAnnotationHeaders
    ) async throws(Amazon.S3.Failure) -> [Byte] {
        try await self.contract.getObjectAnnotation(bucket: self.bucket, key: self.key, query, headers).body
    }

    public func getObjectAttributes(
        _ query: AmazonS3Contracts1.Request.GetObjectAttributesQuery,
        _ headers: AmazonS3Contracts1.Request.GetObjectAttributesHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.GetObjectAttributesOutput {
        try await self.contract.getObjectAttributes(bucket: self.bucket, key: self.key, query, headers).body
    }

    public func getObjectLegalHold(
        _ query: AmazonS3Contracts1.Request.GetObjectLegalHoldQuery,
        _ headers: AmazonS3Contracts1.Request.GetObjectLegalHoldHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ObjectLockLegalHold {
        try await self.contract.getObjectLegalHold(bucket: self.bucket, key: self.key, query, headers)
    }

    public func putObjectLegalHold(
        _ query: AmazonS3Contracts1.Request.PutObjectLegalHoldQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders,
        _ request: Amazon.S3.ObjectLockLegalHold? = nil
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.putObjectLegalHold(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func getObjectRetention(
        _ query: AmazonS3Contracts1.Request.GetObjectRetentionQuery,
        _ headers: AmazonS3Contracts1.Request.GetObjectRetentionHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ObjectLockRetention {
        try await self.contract.getObjectRetention(bucket: self.bucket, key: self.key, query, headers)
    }

    public func putObjectRetention(
        _ query: AmazonS3Contracts1.Request.PutObjectRetentionQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectRetentionHeaders,
        _ request: Amazon.S3.ObjectLockRetention? = nil
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.putObjectRetention(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func getObjectTorrent(requestPayer: String? = nil, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> [Byte] {
        try await self.contract.getObjectTorrent(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectTorrentHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner)
        ).body
    }

    public func getPart(_ query: AmazonS3Contracts1.Request.GetPartQuery, _ headers: AmazonS3Contracts1.Request.GetPartHeaders) async throws(Amazon.S3.Failure) -> [Byte] {
        try await self.contract.getPart(bucket: self.bucket, key: self.key, query, headers).body
    }

    public func listObjectAnnotations(
        _ query: AmazonS3Contracts1.Request.ListObjectAnnotationsQuery,
        _ headers: AmazonS3Contracts1.Request.ListObjectAnnotationsHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListObjectAnnotationsOutput {
        try await self.contract.listObjectAnnotations(bucket: self.bucket, key: self.key, query, headers).body
    }

    public func listParts(_ query: AmazonS3Contracts1.Request.ListPartsQuery, _ headers: AmazonS3Contracts1.Request.ListPartsHeaders) async throws(Amazon.S3.Failure) -> Amazon.S3.ListPartsOutput {
        try await self.contract.listParts(bucket: self.bucket, key: self.key, query, headers).body
    }

    public func putObject(_ headers: AmazonS3Contracts1.Request.PutObjectHeaders, _ request: HTTP.Body.Media) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.putObject(bucket: self.bucket, key: self.key, headers, request)
    }

    public func renameObject(
        renameSource: String,
        ifMatch: String? = nil,
        ifNoneMatch: String? = nil,
        ifModifiedSince: String? = nil,
        ifUnmodifiedSince: String? = nil,
        sourceIfMatch: String? = nil,
        sourceIfNoneMatch: String? = nil,
        sourceIfModifiedSince: String? = nil,
        sourceIfUnmodifiedSince: String? = nil,
        clientToken: String? = nil
    ) async throws(Amazon.S3.Failure) {
        try await self.contract.renameObject(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.RenameObjectHeaders(
                renameSource: renameSource,
                ifMatch: ifMatch,
                ifNoneMatch: ifNoneMatch,
                ifModifiedSince: ifModifiedSince,
                ifUnmodifiedSince: ifUnmodifiedSince,
                sourceIfMatch: sourceIfMatch,
                sourceIfNoneMatch: sourceIfNoneMatch,
                sourceIfModifiedSince: sourceIfModifiedSince,
                sourceIfUnmodifiedSince: sourceIfUnmodifiedSince,
                clientToken: clientToken
            )
        )
    }

    public func restoreObject(
        _ query: AmazonS3Contracts1.Request.RestoreObjectQuery,
        _ headers: AmazonS3Contracts1.Request.RestoreObjectHeaders,
        _ request: Amazon.S3.RestoreRequest? = nil
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.restoreObject(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func selectObjectContent(
        _ headers: AmazonS3Contracts1.Request.SelectObjectContentHeaders,
        _ request: AmazonS3Contracts1.Request.SelectObjectContent
    ) async throws(Amazon.S3.Failure) -> HTTP.Stream<Amazon.S3.SelectObjectContentEventStream, Amazon.S3.Failure> {
        try await self.contract.selectObjectContent(bucket: self.bucket, key: self.key, headers, request)
    }

    public func updateObjectEncryption(
        _ query: AmazonS3Contracts1.Request.UpdateObjectEncryptionQuery,
        _ headers: AmazonS3Contracts1.Request.UpdateObjectEncryptionHeaders,
        _ request: Amazon.S3.ObjectEncryption
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.updateObjectEncryption(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func uploadPart(_ query: AmazonS3Contracts1.Request.UploadPartQuery, _ headers: AmazonS3Contracts1.Request.UploadPartHeaders, _ request: [Byte]) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.uploadPart(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func uploadPartCopy(
        _ query: AmazonS3Contracts1.Request.UploadPartCopyQuery,
        _ headers: AmazonS3Contracts1.Request.UploadPartCopyHeaders
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.CopyPartResult {
        try await self.contract.uploadPartCopy(bucket: self.bucket, key: self.key, query, headers).body
    }

    public func completeMultipartUpload(
        _ query: AmazonS3Contracts1.Request.CompleteMultipartUploadQuery,
        _ headers: AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders,
        _ request: Amazon.S3.CompletedMultipartUpload? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.CompleteMultipartUploadOutput {
        try await self.contract.completeMultipartUpload(bucket: self.bucket, key: self.key, query, headers, request).body
    }

    public func headObject(_ query: AmazonS3Contracts1.Request.HeadObjectQuery, _ headers: AmazonS3Contracts1.Request.HeadObjectHeaders) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.headObject(bucket: self.bucket, key: self.key, query, headers)
    }

    public func abortMultipartUploadReply(
        _ query: AmazonS3Contracts1.Request.AbortMultipartUploadQuery,
        _ headers: AmazonS3Contracts1.Request.AbortMultipartUploadHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.AbortMultipartUploadHeaders, HTTP.Reply.Nothing> {
        try await self.contract.abortMultipartUpload(bucket: self.bucket, key: self.key, query, headers)
    }

    public func copyObjectReply(
        copySource: String,
        acl: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.Acl? = nil,
        cacheControl: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ChecksumAlgorithm? = nil,
        contentDisposition: String? = nil,
        contentEncoding: String? = nil,
        contentLanguage: String? = nil,
        copySourceIfMatch: String? = nil,
        copySourceIfModifiedSince: String? = nil,
        copySourceIfNoneMatch: String? = nil,
        copySourceIfUnmodifiedSince: String? = nil,
        expires: String? = nil,
        grantFullControl: String? = nil,
        grantRead: String? = nil,
        grantReadAcp: String? = nil,
        grantWriteAcp: String? = nil,
        ifMatch: String? = nil,
        ifNoneMatch: String? = nil,
        metadataDirective: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.MetadataDirective? = nil,
        taggingDirective: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.TaggingDirective? = nil,
        annotationDirective: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.AnnotationDirective? = nil,
        serverSideEncryption: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ServerSideEncryption? = nil,
        storageClass: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.StorageClass? = nil,
        websiteRedirectLocation: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        sseKmsKeyId: String? = nil,
        sseKmsEncryptionContext: String? = nil,
        bucketKeyEnabled: Bool? = nil,
        copySourceSseCustomerAlgorithm: String? = nil,
        copySourceSseCustomerKey: String? = nil,
        copySourceSseCustomerKeyMd5: String? = nil,
        requestPayer: String? = nil,
        tagging: String? = nil,
        objectLockMode: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockMode? = nil,
        objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        objectLockLegalHoldStatus: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockLegalHoldStatus? = nil,
        objectLockEventHold: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockEventHold? = nil,
        objectLockEventHoldDurationDays: Int32? = nil,
        objectLockEventHoldDurationYears: Int32? = nil,
        expectedBucketOwner: String? = nil,
        expectedSourceBucketOwner: String? = nil,
        metadata: [String: String] = [:]
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.CopyObjectHeaders, Amazon.S3.CopyObjectResult> {
        try await self.contract.copyObject(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.CopyObjectHeaders(
                copySource: copySource,
                acl: acl,
                cacheControl: cacheControl,
                checksumAlgorithm: checksumAlgorithm,
                contentDisposition: contentDisposition,
                contentEncoding: contentEncoding,
                contentLanguage: contentLanguage,
                copySourceIfMatch: copySourceIfMatch,
                copySourceIfModifiedSince: copySourceIfModifiedSince,
                copySourceIfNoneMatch: copySourceIfNoneMatch,
                copySourceIfUnmodifiedSince: copySourceIfUnmodifiedSince,
                expires: expires,
                grantFullControl: grantFullControl,
                grantRead: grantRead,
                grantReadAcp: grantReadAcp,
                grantWriteAcp: grantWriteAcp,
                ifMatch: ifMatch,
                ifNoneMatch: ifNoneMatch,
                metadataDirective: metadataDirective,
                taggingDirective: taggingDirective,
                annotationDirective: annotationDirective,
                serverSideEncryption: serverSideEncryption,
                storageClass: storageClass,
                websiteRedirectLocation: websiteRedirectLocation,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                sseKmsKeyId: sseKmsKeyId,
                sseKmsEncryptionContext: sseKmsEncryptionContext,
                bucketKeyEnabled: bucketKeyEnabled,
                copySourceSseCustomerAlgorithm: copySourceSseCustomerAlgorithm,
                copySourceSseCustomerKey: copySourceSseCustomerKey,
                copySourceSseCustomerKeyMd5: copySourceSseCustomerKeyMd5,
                requestPayer: requestPayer,
                tagging: tagging,
                objectLockMode: objectLockMode,
                objectLockRetainUntilDate: objectLockRetainUntilDate,
                objectLockLegalHoldStatus: objectLockLegalHoldStatus,
                objectLockEventHold: objectLockEventHold,
                objectLockEventHoldDurationDays: objectLockEventHoldDurationDays,
                objectLockEventHoldDurationYears: objectLockEventHoldDurationYears,
                expectedBucketOwner: expectedBucketOwner,
                expectedSourceBucketOwner: expectedSourceBucketOwner,
                metadata: metadata
            )
        )
    }

    public func createMultipartUploadReply(
        acl: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.Acl? = nil,
        cacheControl: String? = nil,
        contentDisposition: String? = nil,
        contentEncoding: String? = nil,
        contentLanguage: String? = nil,
        expires: String? = nil,
        grantFullControl: String? = nil,
        grantRead: String? = nil,
        grantReadAcp: String? = nil,
        grantWriteAcp: String? = nil,
        serverSideEncryption: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ServerSideEncryption? = nil,
        storageClass: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.StorageClass? = nil,
        websiteRedirectLocation: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        sseKmsKeyId: String? = nil,
        sseKmsEncryptionContext: String? = nil,
        bucketKeyEnabled: Bool? = nil,
        requestPayer: String? = nil,
        tagging: String? = nil,
        objectLockMode: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockMode? = nil,
        objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        objectLockLegalHoldStatus: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockLegalHoldStatus? = nil,
        objectLockEventHold: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockEventHold? = nil,
        objectLockEventHoldDurationDays: Int32? = nil,
        objectLockEventHoldDurationYears: Int32? = nil,
        expectedBucketOwner: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ChecksumAlgorithm? = nil,
        checksumType: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ChecksumType? = nil,
        metadata: [String: String] = [:]
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders, Amazon.S3.CreateMultipartUploadOutput> {
        try await self.contract.createMultipartUpload(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.CreateMultipartUploadHeaders(
                acl: acl,
                cacheControl: cacheControl,
                contentDisposition: contentDisposition,
                contentEncoding: contentEncoding,
                contentLanguage: contentLanguage,
                expires: expires,
                grantFullControl: grantFullControl,
                grantRead: grantRead,
                grantReadAcp: grantReadAcp,
                grantWriteAcp: grantWriteAcp,
                serverSideEncryption: serverSideEncryption,
                storageClass: storageClass,
                websiteRedirectLocation: websiteRedirectLocation,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                sseKmsKeyId: sseKmsKeyId,
                sseKmsEncryptionContext: sseKmsEncryptionContext,
                bucketKeyEnabled: bucketKeyEnabled,
                requestPayer: requestPayer,
                tagging: tagging,
                objectLockMode: objectLockMode,
                objectLockRetainUntilDate: objectLockRetainUntilDate,
                objectLockLegalHoldStatus: objectLockLegalHoldStatus,
                objectLockEventHold: objectLockEventHold,
                objectLockEventHoldDurationDays: objectLockEventHoldDurationDays,
                objectLockEventHoldDurationYears: objectLockEventHoldDurationYears,
                expectedBucketOwner: expectedBucketOwner,
                checksumAlgorithm: checksumAlgorithm,
                checksumType: checksumType,
                metadata: metadata
            )
        )
    }

    public func deleteObjectReply(
        _ query: AmazonS3Contracts1.Request.DeleteObjectQuery,
        _ headers: AmazonS3Contracts1.Request.DeleteObjectHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.DeleteObjectHeaders, HTTP.Reply.Nothing> {
        try await self.contract.deleteObject(bucket: self.bucket, key: self.key, query, headers)
    }

    public func putObjectAnnotationReply(
        _ query: AmazonS3Contracts1.Request.PutObjectAnnotationQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectAnnotationHeaders,
        _ request: [Byte]
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders, Amazon.S3.PutObjectAnnotationOutput> {
        try await self.contract.putObjectAnnotation(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func deleteObjectAnnotationReply(
        _ query: AmazonS3Contracts1.Request.DeleteObjectAnnotationQuery,
        _ headers: AmazonS3Contracts1.Request.DeleteObjectAnnotationHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.DeleteObjectAnnotationHeaders, HTTP.Reply.Nothing> {
        try await self.contract.deleteObjectAnnotation(bucket: self.bucket, key: self.key, query, headers)
    }

    public func getObjectTaggingReply(
        _ query: AmazonS3Contracts1.Request.GetObjectTaggingQuery,
        _ headers: AmazonS3Contracts1.Request.GetObjectTaggingHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectTaggingHeaders, Amazon.S3.GetObjectTaggingOutput> {
        try await self.contract.getObjectTagging(bucket: self.bucket, key: self.key, query, headers)
    }

    public func putObjectTaggingReply(
        _ query: AmazonS3Contracts1.Request.PutObjectTaggingQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectTaggingHeaders,
        _ request: AmazonS3Contracts1.Request.PutObjectTagging
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectTaggingHeaders, HTTP.Reply.Nothing> {
        try await self.contract.putObjectTagging(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func deleteObjectTaggingReply(
        _ query: AmazonS3Contracts1.Request.DeleteObjectTaggingQuery,
        _ headers: AmazonS3Contracts1.Request.DeleteObjectTaggingHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.DeleteObjectTaggingHeaders, HTTP.Reply.Nothing> {
        try await self.contract.deleteObjectTagging(bucket: self.bucket, key: self.key, query, headers)
    }

    public func getObjectReply(
        _ query: AmazonS3Contracts1.Request.GetObjectQuery,
        _ headers: AmazonS3Contracts1.Request.GetObjectHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectHeaders, [Byte]> {
        try await self.contract.getObject(bucket: self.bucket, key: self.key, query, headers)
    }

    public func getObjectAclReply(
        _ query: AmazonS3Contracts1.Request.GetObjectAclQuery,
        _ headers: AmazonS3Contracts1.Request.GetObjectAclHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectAclHeaders, Amazon.S3.GetObjectAclOutput> {
        try await self.contract.getObjectAcl(bucket: self.bucket, key: self.key, query, headers)
    }

    public func putObjectAclReply(
        _ query: AmazonS3Contracts1.Request.PutObjectAclQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectAclHeaders,
        _ request: Amazon.S3.AccessControlPolicy? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectAclHeaders, HTTP.Reply.Nothing> {
        try await self.contract.putObjectAcl(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func getObjectAnnotationReply(
        _ query: AmazonS3Contracts1.Request.GetObjectAnnotationQuery,
        _ headers: AmazonS3Contracts1.Request.GetObjectAnnotationHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders, [Byte]> {
        try await self.contract.getObjectAnnotation(bucket: self.bucket, key: self.key, query, headers)
    }

    public func getObjectAttributesReply(
        _ query: AmazonS3Contracts1.Request.GetObjectAttributesQuery,
        _ headers: AmazonS3Contracts1.Request.GetObjectAttributesHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectAttributesHeaders, Amazon.S3.GetObjectAttributesOutput> {
        try await self.contract.getObjectAttributes(bucket: self.bucket, key: self.key, query, headers)
    }

    public func putObjectLegalHoldReply(
        _ query: AmazonS3Contracts1.Request.PutObjectLegalHoldQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders,
        _ request: Amazon.S3.ObjectLockLegalHold? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectLegalHoldHeaders, HTTP.Reply.Nothing> {
        try await self.contract.putObjectLegalHold(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func putObjectRetentionReply(
        _ query: AmazonS3Contracts1.Request.PutObjectRetentionQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectRetentionHeaders,
        _ request: Amazon.S3.ObjectLockRetention? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectRetentionHeaders, HTTP.Reply.Nothing> {
        try await self.contract.putObjectRetention(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func getObjectTorrentReply(
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectTorrentHeaders, [Byte]> {
        try await self.contract.getObjectTorrent(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectTorrentHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func getPartReply(
        _ query: AmazonS3Contracts1.Request.GetPartQuery,
        _ headers: AmazonS3Contracts1.Request.GetPartHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetPartHeaders, [Byte]> {
        try await self.contract.getPart(bucket: self.bucket, key: self.key, query, headers)
    }

    public func listObjectAnnotationsReply(
        _ query: AmazonS3Contracts1.Request.ListObjectAnnotationsQuery,
        _ headers: AmazonS3Contracts1.Request.ListObjectAnnotationsHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListObjectAnnotationsHeaders, Amazon.S3.ListObjectAnnotationsOutput> {
        try await self.contract.listObjectAnnotations(bucket: self.bucket, key: self.key, query, headers)
    }

    public func listPartsReply(
        _ query: AmazonS3Contracts1.Request.ListPartsQuery,
        _ headers: AmazonS3Contracts1.Request.ListPartsHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListPartsHeaders, Amazon.S3.ListPartsOutput> {
        try await self.contract.listParts(bucket: self.bucket, key: self.key, query, headers)
    }

    public func putObjectReply(
        _ headers: AmazonS3Contracts1.Request.PutObjectHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectHeaders, HTTP.Reply.Nothing> {
        try await self.contract.putObject(bucket: self.bucket, key: self.key, headers, request)
    }

    public func restoreObjectReply(
        _ query: AmazonS3Contracts1.Request.RestoreObjectQuery,
        _ headers: AmazonS3Contracts1.Request.RestoreObjectHeaders,
        _ request: Amazon.S3.RestoreRequest? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.RestoreObjectHeaders, HTTP.Reply.Nothing> {
        try await self.contract.restoreObject(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func updateObjectEncryptionReply(
        _ query: AmazonS3Contracts1.Request.UpdateObjectEncryptionQuery,
        _ headers: AmazonS3Contracts1.Request.UpdateObjectEncryptionHeaders,
        _ request: Amazon.S3.ObjectEncryption
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.UpdateObjectEncryptionHeaders, HTTP.Reply.Nothing> {
        try await self.contract.updateObjectEncryption(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func uploadPartReply(
        _ query: AmazonS3Contracts1.Request.UploadPartQuery,
        _ headers: AmazonS3Contracts1.Request.UploadPartHeaders,
        _ request: [Byte]
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.UploadPartHeaders, HTTP.Reply.Nothing> {
        try await self.contract.uploadPart(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func uploadPartCopyReply(
        _ query: AmazonS3Contracts1.Request.UploadPartCopyQuery,
        _ headers: AmazonS3Contracts1.Request.UploadPartCopyHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.UploadPartCopyHeaders, Amazon.S3.CopyPartResult> {
        try await self.contract.uploadPartCopy(bucket: self.bucket, key: self.key, query, headers)
    }

    public func completeMultipartUploadReply(
        _ query: AmazonS3Contracts1.Request.CompleteMultipartUploadQuery,
        _ headers: AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders,
        _ request: Amazon.S3.CompletedMultipartUpload? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders, Amazon.S3.CompleteMultipartUploadOutput> {
        try await self.contract.completeMultipartUpload(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func headObjectReply(
        _ query: AmazonS3Contracts1.Request.HeadObjectQuery,
        _ headers: AmazonS3Contracts1.Request.HeadObjectHeaders
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.HeadObjectHeaders, HTTP.Reply.Nothing> {
        try await self.contract.headObject(bucket: self.bucket, key: self.key, query, headers)
    }
}
