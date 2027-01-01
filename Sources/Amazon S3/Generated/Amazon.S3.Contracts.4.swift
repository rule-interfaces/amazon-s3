public import Amazon_S3_Contracts_1
public import Async_Sequence
public import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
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
    public func abortMultipartUpload(uploadId: String, requestPayer: String? = nil, expectedBucketOwner: String? = nil, ifMatchInitiatedTime: String? = nil) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.abortMultipartUpload(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.AbortMultipartUploadQuery(uploadId: uploadId),
            AmazonS3Contracts1.Request.AbortMultipartUploadHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, ifMatchInitiatedTime: ifMatchInitiatedTime)
        )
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

    public func deleteObject(
        versionId: String? = nil,
        mfa: String? = nil,
        requestPayer: String? = nil,
        bypassGovernanceRetention: Bool? = nil,
        expectedBucketOwner: String? = nil,
        ifMatch: String? = nil,
        ifMatchLastModifiedTime: String? = nil,
        ifMatchSize: Int64? = nil
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.deleteObject(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.DeleteObjectQuery(versionId: versionId),
            AmazonS3Contracts1.Request.DeleteObjectHeaders(
                mfa: mfa,
                requestPayer: requestPayer,
                bypassGovernanceRetention: bypassGovernanceRetention,
                expectedBucketOwner: expectedBucketOwner,
                ifMatch: ifMatch,
                ifMatchLastModifiedTime: ifMatchLastModifiedTime,
                ifMatchSize: ifMatchSize
            )
        )
    }

    public func putObjectAnnotation(
        _ query: AmazonS3Contracts1.Request.PutObjectAnnotationQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectAnnotationHeaders,
        _ request: [Byte]
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.PutObjectAnnotationOutput {
        try await self.contract.putObjectAnnotation(bucket: self.bucket, key: self.key, query, headers, request).body
    }

    public func deleteObjectAnnotation(
        annotationName: String,
        versionId: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        objectIfMatch: String? = nil
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.deleteObjectAnnotation(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.DeleteObjectAnnotationQuery(annotationName: annotationName, versionId: versionId),
            AmazonS3Contracts1.Request.DeleteObjectAnnotationHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, objectIfMatch: objectIfMatch)
        )
    }

    public func getObjectTagging(versionId: String? = nil, expectedBucketOwner: String? = nil, requestPayer: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetObjectTaggingOutput {
        try await self.contract.getObjectTagging(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectTaggingQuery(versionId: versionId),
            AmazonS3Contracts1.Request.GetObjectTaggingHeaders(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer)
        ).body
    }

    public func putObjectTagging(
        tagSet: [Amazon.S3.Tag],
        versionId: String? = nil,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectTaggingHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil,
        requestPayer: String? = nil
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.putObjectTagging(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.PutObjectTaggingQuery(versionId: versionId),
            AmazonS3Contracts1.Request.PutObjectTaggingHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer),
            AmazonS3Contracts1.Request.PutObjectTagging(tagSet: tagSet)
        )
    }

    public func deleteObjectTagging(versionId: String? = nil, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.deleteObjectTagging(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.DeleteObjectTaggingQuery(versionId: versionId),
            AmazonS3Contracts1.Request.DeleteObjectTaggingHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func getObject(
        responseCacheControl: String? = nil,
        responseContentDisposition: String? = nil,
        responseContentEncoding: String? = nil,
        responseContentLanguage: String? = nil,
        responseContentType: String? = nil,
        responseExpires: String? = nil,
        versionId: String? = nil,
        partNumber: Int32? = nil,
        ifMatch: String? = nil,
        ifModifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifUnmodifiedSince: String? = nil,
        range: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        checksumMode: String? = nil
    ) async throws(Amazon.S3.Failure) -> [Byte] {
        try await self.contract.getObject(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectQuery(
                responseCacheControl: responseCacheControl,
                responseContentDisposition: responseContentDisposition,
                responseContentEncoding: responseContentEncoding,
                responseContentLanguage: responseContentLanguage,
                responseContentType: responseContentType,
                responseExpires: responseExpires,
                versionId: versionId,
                partNumber: partNumber
            ),
            AmazonS3Contracts1.Request.GetObjectHeaders(
                ifMatch: ifMatch,
                ifModifiedSince: ifModifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifUnmodifiedSince: ifUnmodifiedSince,
                range: range,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                requestPayer: requestPayer,
                expectedBucketOwner: expectedBucketOwner,
                checksumMode: checksumMode
            )
        ).body
    }

    public func getObjectAcl(versionId: String? = nil, requestPayer: String? = nil, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.GetObjectAclOutput {
        try await self.contract.getObjectAcl(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectAclQuery(versionId: versionId),
            AmazonS3Contracts1.Request.GetObjectAclHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner)
        ).body
    }

    public func putObjectAcl(
        _ query: AmazonS3Contracts1.Request.PutObjectAclQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectAclHeaders,
        _ request: Amazon.S3.AccessControlPolicy? = nil
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.putObjectAcl(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func getObjectAnnotation(
        annotationName: String,
        versionId: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        checksumMode: String? = nil
    ) async throws(Amazon.S3.Failure) -> [Byte] {
        try await self.contract.getObjectAnnotation(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectAnnotationQuery(annotationName: annotationName, versionId: versionId),
            AmazonS3Contracts1.Request.GetObjectAnnotationHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, checksumMode: checksumMode)
        ).body
    }

    public func getObjectAttributes(
        objectAttributes: [AmazonS3Contracts1.Request.GetObjectAttributesHeaders.Values.ObjectAttributes],
        versionId: String? = nil,
        maxParts: Int32? = nil,
        partNumberMarker: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.GetObjectAttributesOutput {
        try await self.contract.getObjectAttributes(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectAttributesQuery(versionId: versionId),
            AmazonS3Contracts1.Request.GetObjectAttributesHeaders(
                objectAttributes: objectAttributes,
                maxParts: maxParts,
                partNumberMarker: partNumberMarker,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                requestPayer: requestPayer,
                expectedBucketOwner: expectedBucketOwner
            )
        ).body
    }

    public func getObjectLegalHold(versionId: String? = nil, requestPayer: String? = nil, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.ObjectLockLegalHold {
        try await self.contract.getObjectLegalHold(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectLegalHoldQuery(versionId: versionId),
            AmazonS3Contracts1.Request.GetObjectLegalHoldHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func putObjectLegalHold(
        _ query: AmazonS3Contracts1.Request.PutObjectLegalHoldQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders,
        _ request: Amazon.S3.ObjectLockLegalHold? = nil
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.putObjectLegalHold(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func getObjectRetention(versionId: String? = nil, requestPayer: String? = nil, expectedBucketOwner: String? = nil) async throws(Amazon.S3.Failure) -> Amazon.S3.ObjectLockRetention {
        try await self.contract.getObjectRetention(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectRetentionQuery(versionId: versionId),
            AmazonS3Contracts1.Request.GetObjectRetentionHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner)
        )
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

    public func getPart(
        uploadId: String,
        partNumber: Int32,
        range: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        checksumMode: String? = nil
    ) async throws(Amazon.S3.Failure) -> [Byte] {
        try await self.contract.getPart(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetPartQuery(uploadId: uploadId, partNumber: partNumber),
            AmazonS3Contracts1.Request.GetPartHeaders(range: range, requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, checksumMode: checksumMode)
        ).body
    }

    public func listObjectAnnotations(
        versionId: String? = nil,
        maxAnnotationResults: Int32? = nil,
        annotationPrefix: String? = nil,
        continuationToken: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListObjectAnnotationsOutput {
        try await self.contract.listObjectAnnotations(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.ListObjectAnnotationsQuery(
                versionId: versionId,
                maxAnnotationResults: maxAnnotationResults,
                annotationPrefix: annotationPrefix,
                continuationToken: continuationToken
            ),
            AmazonS3Contracts1.Request.ListObjectAnnotationsHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner)
        ).body
    }

    public func listParts(
        uploadId: String,
        maxParts: Int32? = nil,
        partNumberMarker: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.ListPartsOutput {
        try await self.contract.listParts(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.ListPartsQuery(uploadId: uploadId, maxParts: maxParts, partNumberMarker: partNumberMarker),
            AmazonS3Contracts1.Request.ListPartsHeaders(
                requestPayer: requestPayer,
                expectedBucketOwner: expectedBucketOwner,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5
            )
        ).body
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
        expression: String,
        inputSerialization: Amazon.S3.InputSerialization,
        outputSerialization: Amazon.S3.OutputSerialization,
        requestProgress: Amazon.S3.RequestProgress? = nil,
        scanRange: Amazon.S3.ScanRange? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> Async.Sequence.Witness<Amazon.S3.SelectObjectContentEventStream, Amazon.S3.Failure> {
        try await self.contract.selectObjectContent(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.SelectObjectContentHeaders(
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                expectedBucketOwner: expectedBucketOwner
            ),
            AmazonS3Contracts1.Request.SelectObjectContent(
                expression: expression,
                inputSerialization: inputSerialization,
                outputSerialization: outputSerialization,
                requestProgress: requestProgress,
                scanRange: scanRange
            )
        )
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
        partNumber: Int32,
        uploadId: String,
        copySource: String,
        copySourceIfMatch: String? = nil,
        copySourceIfModifiedSince: String? = nil,
        copySourceIfNoneMatch: String? = nil,
        copySourceIfUnmodifiedSince: String? = nil,
        copySourceRange: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        copySourceSseCustomerAlgorithm: String? = nil,
        copySourceSseCustomerKey: String? = nil,
        copySourceSseCustomerKeyMd5: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        expectedSourceBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.CopyPartResult {
        try await self.contract.uploadPartCopy(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.UploadPartCopyQuery(partNumber: partNumber, uploadId: uploadId),
            AmazonS3Contracts1.Request.UploadPartCopyHeaders(
                copySource: copySource,
                copySourceIfMatch: copySourceIfMatch,
                copySourceIfModifiedSince: copySourceIfModifiedSince,
                copySourceIfNoneMatch: copySourceIfNoneMatch,
                copySourceIfUnmodifiedSince: copySourceIfUnmodifiedSince,
                copySourceRange: copySourceRange,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                copySourceSseCustomerAlgorithm: copySourceSseCustomerAlgorithm,
                copySourceSseCustomerKey: copySourceSseCustomerKey,
                copySourceSseCustomerKeyMd5: copySourceSseCustomerKeyMd5,
                requestPayer: requestPayer,
                expectedBucketOwner: expectedBucketOwner,
                expectedSourceBucketOwner: expectedSourceBucketOwner
            )
        ).body
    }

    public func completeMultipartUpload(
        _ query: AmazonS3Contracts1.Request.CompleteMultipartUploadQuery,
        _ headers: AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders,
        _ request: Amazon.S3.CompletedMultipartUpload? = nil
    ) async throws(Amazon.S3.Failure) -> Amazon.S3.CompleteMultipartUploadOutput {
        try await self.contract.completeMultipartUpload(bucket: self.bucket, key: self.key, query, headers, request).body
    }

    public func headObject(
        responseCacheControl: String? = nil,
        responseContentDisposition: String? = nil,
        responseContentEncoding: String? = nil,
        responseContentLanguage: String? = nil,
        responseContentType: String? = nil,
        responseExpires: String? = nil,
        versionId: String? = nil,
        partNumber: Int32? = nil,
        ifMatch: String? = nil,
        ifModifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifUnmodifiedSince: String? = nil,
        range: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        checksumMode: String? = nil
    ) async throws(Amazon.S3.Failure) {
        _ = try await self.contract.headObject(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.HeadObjectQuery(
                responseCacheControl: responseCacheControl,
                responseContentDisposition: responseContentDisposition,
                responseContentEncoding: responseContentEncoding,
                responseContentLanguage: responseContentLanguage,
                responseContentType: responseContentType,
                responseExpires: responseExpires,
                versionId: versionId,
                partNumber: partNumber
            ),
            AmazonS3Contracts1.Request.HeadObjectHeaders(
                ifMatch: ifMatch,
                ifModifiedSince: ifModifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifUnmodifiedSince: ifUnmodifiedSince,
                range: range,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                requestPayer: requestPayer,
                expectedBucketOwner: expectedBucketOwner,
                checksumMode: checksumMode
            )
        )
    }

    public func abortMultipartUploadReply(
        uploadId: String,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        ifMatchInitiatedTime: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.AbortMultipartUploadHeaders, HTTP.Reply.Nothing> {
        try await self.contract.abortMultipartUpload(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.AbortMultipartUploadQuery(uploadId: uploadId),
            AmazonS3Contracts1.Request.AbortMultipartUploadHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, ifMatchInitiatedTime: ifMatchInitiatedTime)
        )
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
        versionId: String? = nil,
        mfa: String? = nil,
        requestPayer: String? = nil,
        bypassGovernanceRetention: Bool? = nil,
        expectedBucketOwner: String? = nil,
        ifMatch: String? = nil,
        ifMatchLastModifiedTime: String? = nil,
        ifMatchSize: Int64? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.DeleteObjectHeaders, HTTP.Reply.Nothing> {
        try await self.contract.deleteObject(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.DeleteObjectQuery(versionId: versionId),
            AmazonS3Contracts1.Request.DeleteObjectHeaders(
                mfa: mfa,
                requestPayer: requestPayer,
                bypassGovernanceRetention: bypassGovernanceRetention,
                expectedBucketOwner: expectedBucketOwner,
                ifMatch: ifMatch,
                ifMatchLastModifiedTime: ifMatchLastModifiedTime,
                ifMatchSize: ifMatchSize
            )
        )
    }

    public func putObjectAnnotationReply(
        _ query: AmazonS3Contracts1.Request.PutObjectAnnotationQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectAnnotationHeaders,
        _ request: [Byte]
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectAnnotationHeaders, Amazon.S3.PutObjectAnnotationOutput> {
        try await self.contract.putObjectAnnotation(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func deleteObjectAnnotationReply(
        annotationName: String,
        versionId: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        objectIfMatch: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.DeleteObjectAnnotationHeaders, HTTP.Reply.Nothing> {
        try await self.contract.deleteObjectAnnotation(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.DeleteObjectAnnotationQuery(annotationName: annotationName, versionId: versionId),
            AmazonS3Contracts1.Request.DeleteObjectAnnotationHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, objectIfMatch: objectIfMatch)
        )
    }

    public func getObjectTaggingReply(
        versionId: String? = nil,
        expectedBucketOwner: String? = nil,
        requestPayer: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectTaggingHeaders, Amazon.S3.GetObjectTaggingOutput> {
        try await self.contract.getObjectTagging(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectTaggingQuery(versionId: versionId),
            AmazonS3Contracts1.Request.GetObjectTaggingHeaders(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer)
        )
    }

    public func putObjectTaggingReply(
        tagSet: [Amazon.S3.Tag],
        versionId: String? = nil,
        contentMd5: String? = nil,
        checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectTaggingHeaders.Values.ChecksumAlgorithm? = nil,
        expectedBucketOwner: String? = nil,
        requestPayer: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectTaggingHeaders, HTTP.Reply.Nothing> {
        try await self.contract.putObjectTagging(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.PutObjectTaggingQuery(versionId: versionId),
            AmazonS3Contracts1.Request.PutObjectTaggingHeaders(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer),
            AmazonS3Contracts1.Request.PutObjectTagging(tagSet: tagSet)
        )
    }

    public func deleteObjectTaggingReply(
        versionId: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.DeleteObjectTaggingHeaders, HTTP.Reply.Nothing> {
        try await self.contract.deleteObjectTagging(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.DeleteObjectTaggingQuery(versionId: versionId),
            AmazonS3Contracts1.Request.DeleteObjectTaggingHeaders(expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func getObjectReply(
        responseCacheControl: String? = nil,
        responseContentDisposition: String? = nil,
        responseContentEncoding: String? = nil,
        responseContentLanguage: String? = nil,
        responseContentType: String? = nil,
        responseExpires: String? = nil,
        versionId: String? = nil,
        partNumber: Int32? = nil,
        ifMatch: String? = nil,
        ifModifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifUnmodifiedSince: String? = nil,
        range: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        checksumMode: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectHeaders, [Byte]> {
        try await self.contract.getObject(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectQuery(
                responseCacheControl: responseCacheControl,
                responseContentDisposition: responseContentDisposition,
                responseContentEncoding: responseContentEncoding,
                responseContentLanguage: responseContentLanguage,
                responseContentType: responseContentType,
                responseExpires: responseExpires,
                versionId: versionId,
                partNumber: partNumber
            ),
            AmazonS3Contracts1.Request.GetObjectHeaders(
                ifMatch: ifMatch,
                ifModifiedSince: ifModifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifUnmodifiedSince: ifUnmodifiedSince,
                range: range,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                requestPayer: requestPayer,
                expectedBucketOwner: expectedBucketOwner,
                checksumMode: checksumMode
            )
        )
    }

    public func getObjectAclReply(
        versionId: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectAclHeaders, Amazon.S3.GetObjectAclOutput> {
        try await self.contract.getObjectAcl(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectAclQuery(versionId: versionId),
            AmazonS3Contracts1.Request.GetObjectAclHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func putObjectAclReply(
        _ query: AmazonS3Contracts1.Request.PutObjectAclQuery,
        _ headers: AmazonS3Contracts1.Request.PutObjectAclHeaders,
        _ request: Amazon.S3.AccessControlPolicy? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.PutObjectAclHeaders, HTTP.Reply.Nothing> {
        try await self.contract.putObjectAcl(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func getObjectAnnotationReply(
        annotationName: String,
        versionId: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        checksumMode: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectAnnotationHeaders, [Byte]> {
        try await self.contract.getObjectAnnotation(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectAnnotationQuery(annotationName: annotationName, versionId: versionId),
            AmazonS3Contracts1.Request.GetObjectAnnotationHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, checksumMode: checksumMode)
        )
    }

    public func getObjectAttributesReply(
        objectAttributes: [AmazonS3Contracts1.Request.GetObjectAttributesHeaders.Values.ObjectAttributes],
        versionId: String? = nil,
        maxParts: Int32? = nil,
        partNumberMarker: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetObjectAttributesHeaders, Amazon.S3.GetObjectAttributesOutput> {
        try await self.contract.getObjectAttributes(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetObjectAttributesQuery(versionId: versionId),
            AmazonS3Contracts1.Request.GetObjectAttributesHeaders(
                objectAttributes: objectAttributes,
                maxParts: maxParts,
                partNumberMarker: partNumberMarker,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                requestPayer: requestPayer,
                expectedBucketOwner: expectedBucketOwner
            )
        )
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
        uploadId: String,
        partNumber: Int32,
        range: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        checksumMode: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.GetPartHeaders, [Byte]> {
        try await self.contract.getPart(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.GetPartQuery(uploadId: uploadId, partNumber: partNumber),
            AmazonS3Contracts1.Request.GetPartHeaders(range: range, requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, checksumMode: checksumMode)
        )
    }

    public func listObjectAnnotationsReply(
        versionId: String? = nil,
        maxAnnotationResults: Int32? = nil,
        annotationPrefix: String? = nil,
        continuationToken: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListObjectAnnotationsHeaders, Amazon.S3.ListObjectAnnotationsOutput> {
        try await self.contract.listObjectAnnotations(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.ListObjectAnnotationsQuery(
                versionId: versionId,
                maxAnnotationResults: maxAnnotationResults,
                annotationPrefix: annotationPrefix,
                continuationToken: continuationToken
            ),
            AmazonS3Contracts1.Request.ListObjectAnnotationsHeaders(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner)
        )
    }

    public func listPartsReply(
        uploadId: String,
        maxParts: Int32? = nil,
        partNumberMarker: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.ListPartsHeaders, Amazon.S3.ListPartsOutput> {
        try await self.contract.listParts(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.ListPartsQuery(uploadId: uploadId, maxParts: maxParts, partNumberMarker: partNumberMarker),
            AmazonS3Contracts1.Request.ListPartsHeaders(
                requestPayer: requestPayer,
                expectedBucketOwner: expectedBucketOwner,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5
            )
        )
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
        partNumber: Int32,
        uploadId: String,
        copySource: String,
        copySourceIfMatch: String? = nil,
        copySourceIfModifiedSince: String? = nil,
        copySourceIfNoneMatch: String? = nil,
        copySourceIfUnmodifiedSince: String? = nil,
        copySourceRange: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        copySourceSseCustomerAlgorithm: String? = nil,
        copySourceSseCustomerKey: String? = nil,
        copySourceSseCustomerKeyMd5: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        expectedSourceBucketOwner: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.UploadPartCopyHeaders, Amazon.S3.CopyPartResult> {
        try await self.contract.uploadPartCopy(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.UploadPartCopyQuery(partNumber: partNumber, uploadId: uploadId),
            AmazonS3Contracts1.Request.UploadPartCopyHeaders(
                copySource: copySource,
                copySourceIfMatch: copySourceIfMatch,
                copySourceIfModifiedSince: copySourceIfModifiedSince,
                copySourceIfNoneMatch: copySourceIfNoneMatch,
                copySourceIfUnmodifiedSince: copySourceIfUnmodifiedSince,
                copySourceRange: copySourceRange,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                copySourceSseCustomerAlgorithm: copySourceSseCustomerAlgorithm,
                copySourceSseCustomerKey: copySourceSseCustomerKey,
                copySourceSseCustomerKeyMd5: copySourceSseCustomerKeyMd5,
                requestPayer: requestPayer,
                expectedBucketOwner: expectedBucketOwner,
                expectedSourceBucketOwner: expectedSourceBucketOwner
            )
        )
    }

    public func completeMultipartUploadReply(
        _ query: AmazonS3Contracts1.Request.CompleteMultipartUploadQuery,
        _ headers: AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders,
        _ request: Amazon.S3.CompletedMultipartUpload? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders, Amazon.S3.CompleteMultipartUploadOutput> {
        try await self.contract.completeMultipartUpload(bucket: self.bucket, key: self.key, query, headers, request)
    }

    public func headObjectReply(
        responseCacheControl: String? = nil,
        responseContentDisposition: String? = nil,
        responseContentEncoding: String? = nil,
        responseContentLanguage: String? = nil,
        responseContentType: String? = nil,
        responseExpires: String? = nil,
        versionId: String? = nil,
        partNumber: Int32? = nil,
        ifMatch: String? = nil,
        ifModifiedSince: String? = nil,
        ifNoneMatch: String? = nil,
        ifUnmodifiedSince: String? = nil,
        range: String? = nil,
        sseCustomerAlgorithm: String? = nil,
        sseCustomerKey: String? = nil,
        sseCustomerKeyMd5: String? = nil,
        requestPayer: String? = nil,
        expectedBucketOwner: String? = nil,
        checksumMode: String? = nil
    ) async throws(Amazon.S3.Failure) -> HTTP.Reply.Message<AmazonS3Contracts.API.Reply.HeadObjectHeaders, HTTP.Reply.Nothing> {
        try await self.contract.headObject(
            bucket: self.bucket,
            key: self.key,
            AmazonS3Contracts1.Request.HeadObjectQuery(
                responseCacheControl: responseCacheControl,
                responseContentDisposition: responseContentDisposition,
                responseContentEncoding: responseContentEncoding,
                responseContentLanguage: responseContentLanguage,
                responseContentType: responseContentType,
                responseExpires: responseExpires,
                versionId: versionId,
                partNumber: partNumber
            ),
            AmazonS3Contracts1.Request.HeadObjectHeaders(
                ifMatch: ifMatch,
                ifModifiedSince: ifModifiedSince,
                ifNoneMatch: ifNoneMatch,
                ifUnmodifiedSince: ifUnmodifiedSince,
                range: range,
                sseCustomerAlgorithm: sseCustomerAlgorithm,
                sseCustomerKey: sseCustomerKey,
                sseCustomerKeyMd5: sseCustomerKeyMd5,
                requestPayer: requestPayer,
                expectedBucketOwner: expectedBucketOwner,
                checksumMode: checksumMode
            )
        )
    }
}
