public import Amazon_S3_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import IETF_RFC_3339
public import XML

extension AmazonS3Contracts1 {
    public enum Request {}
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AbortMultipartUploadQuery: Hashable, Sendable, Form.Coded {
        @Named("uploadId")
        public var uploadId: String

        public init(uploadId: String) {
            self.uploadId = uploadId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct AbortMultipartUploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var expectedBucketOwner: String?
        public var ifMatchInitiatedTime: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil, ifMatchInitiatedTime: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.ifMatchInitiatedTime = ifMatchInitiatedTime
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct CopyObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var copySource: String
        public var acl: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.Acl?
        public var cacheControl: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ChecksumAlgorithm?
        public var contentDisposition: String?
        public var contentEncoding: String?
        public var contentLanguage: String?
        public var copySourceIfMatch: String?
        public var copySourceIfModifiedSince: String?
        public var copySourceIfNoneMatch: String?
        public var copySourceIfUnmodifiedSince: String?
        public var expires: String?
        public var grantFullControl: String?
        public var grantRead: String?
        public var grantReadAcp: String?
        public var grantWriteAcp: String?
        public var ifMatch: String?
        public var ifNoneMatch: String?
        public var metadataDirective: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.MetadataDirective?
        public var taggingDirective: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.TaggingDirective?
        public var annotationDirective: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.AnnotationDirective?
        public var serverSideEncryption: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ServerSideEncryption?
        public var storageClass: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.StorageClass?
        public var websiteRedirectLocation: String?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKey: String?
        public var sseCustomerKeyMd5: String?
        public var sseKmsKeyId: String?
        public var sseKmsEncryptionContext: String?
        public var bucketKeyEnabled: Bool?
        public var copySourceSseCustomerAlgorithm: String?
        public var copySourceSseCustomerKey: String?
        public var copySourceSseCustomerKeyMd5: String?
        public var requestPayer: String?
        public var tagging: String?
        public var objectLockMode: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockMode?
        public var objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var objectLockLegalHoldStatus: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockLegalHoldStatus?
        public var objectLockEventHold: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockEventHold?
        public var objectLockEventHoldDurationDays: Int32?
        public var objectLockEventHoldDurationYears: Int32?
        public var expectedBucketOwner: String?
        public var expectedSourceBucketOwner: String?
        public var metadata: [String: String]

        public init(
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
        ) {
            self.copySource = copySource
            self.acl = acl
            self.cacheControl = cacheControl
            self.checksumAlgorithm = checksumAlgorithm
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.copySourceIfMatch = copySourceIfMatch
            self.copySourceIfModifiedSince = copySourceIfModifiedSince
            self.copySourceIfNoneMatch = copySourceIfNoneMatch
            self.copySourceIfUnmodifiedSince = copySourceIfUnmodifiedSince
            self.expires = expires
            self.grantFullControl = grantFullControl
            self.grantRead = grantRead
            self.grantReadAcp = grantReadAcp
            self.grantWriteAcp = grantWriteAcp
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
            self.metadataDirective = metadataDirective
            self.taggingDirective = taggingDirective
            self.annotationDirective = annotationDirective
            self.serverSideEncryption = serverSideEncryption
            self.storageClass = storageClass
            self.websiteRedirectLocation = websiteRedirectLocation
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
            self.copySourceSseCustomerAlgorithm = copySourceSseCustomerAlgorithm
            self.copySourceSseCustomerKey = copySourceSseCustomerKey
            self.copySourceSseCustomerKeyMd5 = copySourceSseCustomerKeyMd5
            self.requestPayer = requestPayer
            self.tagging = tagging
            self.objectLockMode = objectLockMode
            self.objectLockRetainUntilDate = objectLockRetainUntilDate
            self.objectLockLegalHoldStatus = objectLockLegalHoldStatus
            self.objectLockEventHold = objectLockEventHold
            self.objectLockEventHoldDurationDays = objectLockEventHoldDurationDays
            self.objectLockEventHoldDurationYears = objectLockEventHoldDurationYears
            self.expectedBucketOwner = expectedBucketOwner
            self.expectedSourceBucketOwner = expectedSourceBucketOwner
            self.metadata = metadata
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketMetadataConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct CreateBucketMetadataConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct CreateBucketMetadataConfiguration: Hashable, Sendable, XML.Coded {
        public var journalTableConfiguration: Amazon.S3.JournalTableConfiguration
        public var inventoryTableConfiguration: Amazon.S3.InventoryTableConfiguration?
        public var annotationTableConfiguration: Amazon.S3.AnnotationTableConfiguration?

        public init(
            journalTableConfiguration: Amazon.S3.JournalTableConfiguration,
            inventoryTableConfiguration: Amazon.S3.InventoryTableConfiguration? = nil,
            annotationTableConfiguration: Amazon.S3.AnnotationTableConfiguration? = nil
        ) {
            self.journalTableConfiguration = journalTableConfiguration
            self.inventoryTableConfiguration = inventoryTableConfiguration
            self.annotationTableConfiguration = annotationTableConfiguration
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketMetadataConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketMetadataTableConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct CreateBucketMetadataTableConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct CreateBucketMetadataTableConfiguration: Hashable, Sendable, XML.Coded {
        public var s3TablesDestination: Amazon.S3.S3TablesDestination

        public init(s3TablesDestination: Amazon.S3.S3TablesDestination) {
            self.s3TablesDestination = s3TablesDestination
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketMetadataTableConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct CreateMultipartUploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acl: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.Acl?
        public var cacheControl: String?
        public var contentDisposition: String?
        public var contentEncoding: String?
        public var contentLanguage: String?
        public var expires: String?
        public var grantFullControl: String?
        public var grantRead: String?
        public var grantReadAcp: String?
        public var grantWriteAcp: String?
        public var serverSideEncryption: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ServerSideEncryption?
        public var storageClass: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.StorageClass?
        public var websiteRedirectLocation: String?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKey: String?
        public var sseCustomerKeyMd5: String?
        public var sseKmsKeyId: String?
        public var sseKmsEncryptionContext: String?
        public var bucketKeyEnabled: Bool?
        public var requestPayer: String?
        public var tagging: String?
        public var objectLockMode: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockMode?
        public var objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var objectLockLegalHoldStatus: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockLegalHoldStatus?
        public var objectLockEventHold: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockEventHold?
        public var objectLockEventHoldDurationDays: Int32?
        public var objectLockEventHoldDurationYears: Int32?
        public var expectedBucketOwner: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ChecksumAlgorithm?
        public var checksumType: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ChecksumType?
        public var metadata: [String: String]

        public init(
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
        ) {
            self.acl = acl
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.expires = expires
            self.grantFullControl = grantFullControl
            self.grantRead = grantRead
            self.grantReadAcp = grantReadAcp
            self.grantWriteAcp = grantWriteAcp
            self.serverSideEncryption = serverSideEncryption
            self.storageClass = storageClass
            self.websiteRedirectLocation = websiteRedirectLocation
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestPayer = requestPayer
            self.tagging = tagging
            self.objectLockMode = objectLockMode
            self.objectLockRetainUntilDate = objectLockRetainUntilDate
            self.objectLockLegalHoldStatus = objectLockLegalHoldStatus
            self.objectLockEventHold = objectLockEventHold
            self.objectLockEventHoldDurationDays = objectLockEventHoldDurationDays
            self.objectLockEventHoldDurationYears = objectLockEventHoldDurationYears
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumAlgorithm = checksumAlgorithm
            self.checksumType = checksumType
            self.metadata = metadata
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct CreateSessionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var sessionMode: AmazonS3Contracts1.Request.CreateSessionHeaders.Values.SessionMode?
        public var serverSideEncryption: AmazonS3Contracts1.Request.CreateSessionHeaders.Values.ServerSideEncryption?
        public var sseKmsKeyId: String?
        public var sseKmsEncryptionContext: String?
        public var bucketKeyEnabled: Bool?

        public init(
            sessionMode: AmazonS3Contracts1.Request.CreateSessionHeaders.Values.SessionMode? = nil,
            serverSideEncryption: AmazonS3Contracts1.Request.CreateSessionHeaders.Values.ServerSideEncryption? = nil,
            sseKmsKeyId: String? = nil,
            sseKmsEncryptionContext: String? = nil,
            bucketKeyEnabled: Bool? = nil
        ) {
            self.sessionMode = sessionMode
            self.serverSideEncryption = serverSideEncryption
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutBucketAnalyticsConfigurationQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketAnalyticsConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketAnalyticsConfiguration: Hashable, Sendable, XML.Coded {
        public var id: String
        public var storageClassAnalysis: Amazon.S3.StorageClassAnalysis
        public var filter: Amazon.S3.AnalyticsFilter?

        public init(id: String, storageClassAnalysis: Amazon.S3.StorageClassAnalysis, filter: Amazon.S3.AnalyticsFilter? = nil) {
            self.id = id
            self.storageClassAnalysis = storageClassAnalysis
            self.filter = filter
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteBucketAnalyticsConfigurationQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketAnalyticsConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketCorsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketCorsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketCorsHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketCorsHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketCors: Hashable, Sendable, XML.Coded {
        public var corsRules: [Amazon.S3.CORSRule]

        public init(corsRules: [Amazon.S3.CORSRule]) {
            self.corsRules = corsRules
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketCorsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketEncryptionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketEncryptionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketEncryptionHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketEncryptionHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketEncryption: Hashable, Sendable, XML.Coded {
        public var rules: [Amazon.S3.ServerSideEncryptionRule]

        public init(rules: [Amazon.S3.ServerSideEncryptionRule]) {
            self.rules = rules
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketEncryptionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutBucketIntelligentTieringConfigurationQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketIntelligentTieringConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketIntelligentTieringConfiguration: Hashable, Sendable, XML.Coded {
        public var id: String
        public var status: AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfiguration.Status
        public var tierings: [Amazon.S3.Tiering]
        public var filter: Amazon.S3.IntelligentTieringFilter?

        public init(id: String, status: AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfiguration.Status, tierings: [Amazon.S3.Tiering], filter: Amazon.S3.IntelligentTieringFilter? = nil) {
            self.id = id
            self.status = status
            self.tierings = tierings
            self.filter = filter
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteBucketIntelligentTieringConfigurationQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketIntelligentTieringConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutBucketInventoryConfigurationQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketInventoryConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketInventoryConfiguration: Hashable, Sendable, XML.Coded {
        public var destination: Amazon.S3.InventoryDestination
        public var isEnabled: Bool
        public var id: String
        public var includedObjectVersions: AmazonS3Contracts1.Request.PutBucketInventoryConfiguration.IncludedObjectVersions
        public var schedule: Amazon.S3.InventorySchedule
        public var filter: Amazon.S3.InventoryFilter?
        public var optionalFields: [AmazonS3Contracts1.Request.PutBucketInventoryConfiguration.OptionalFields]?

        public init(
            destination: Amazon.S3.InventoryDestination,
            isEnabled: Bool,
            id: String,
            includedObjectVersions: AmazonS3Contracts1.Request.PutBucketInventoryConfiguration.IncludedObjectVersions,
            schedule: Amazon.S3.InventorySchedule,
            filter: Amazon.S3.InventoryFilter? = nil,
            optionalFields: [AmazonS3Contracts1.Request.PutBucketInventoryConfiguration.OptionalFields]? = nil
        ) {
            self.destination = destination
            self.isEnabled = isEnabled
            self.id = id
            self.includedObjectVersions = includedObjectVersions
            self.schedule = schedule
            self.filter = filter
            self.optionalFields = optionalFields
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteBucketInventoryConfigurationQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketInventoryConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketLifecycleConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketLifecycleConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?
        public var transitionDefaultMinimumObjectSize: AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize?

        public init(
            checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil,
            transitionDefaultMinimumObjectSize: AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize? = nil
        ) {
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
            self.transitionDefaultMinimumObjectSize = transitionDefaultMinimumObjectSize
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketLifecycleHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutBucketMetricsConfigurationQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketMetricsConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketMetricsConfiguration: Hashable, Sendable, XML.Coded {
        public var id: String
        public var filter: Amazon.S3.MetricsFilter?

        public init(id: String, filter: Amazon.S3.MetricsFilter? = nil) {
            self.id = id
            self.filter = filter
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteBucketMetricsConfigurationQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketMetricsConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketOwnershipControlsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketOwnershipControlsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var expectedBucketOwner: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders.Values.ChecksumAlgorithm?

        public init(contentMd5: String? = nil, expectedBucketOwner: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders.Values.ChecksumAlgorithm? = nil) {
            self.contentMd5 = contentMd5
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumAlgorithm = checksumAlgorithm
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketOwnershipControls: Hashable, Sendable, XML.Coded {
        public var rules: [Amazon.S3.OwnershipControlsRule]

        public init(rules: [Amazon.S3.OwnershipControlsRule]) {
            self.rules = rules
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketOwnershipControlsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketPolicyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketPolicyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketPolicyHeaders.Values.ChecksumAlgorithm?
        public var confirmRemoveSelfBucketAccess: Bool?
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketPolicyHeaders.Values.ChecksumAlgorithm? = nil,
            confirmRemoveSelfBucketAccess: Bool? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.confirmRemoveSelfBucketAccess = confirmRemoveSelfBucketAccess
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketPolicyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketReplicationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketReplicationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketReplicationHeaders.Values.ChecksumAlgorithm?
        public var token: String?
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketReplicationHeaders.Values.ChecksumAlgorithm? = nil,
            token: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.token = token
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketReplication: Hashable, Sendable, XML.Coded {
        public var role: String
        public var rules: [Amazon.S3.ReplicationRule]

        public init(role: String, rules: [Amazon.S3.ReplicationRule]) {
            self.role = role
            self.rules = rules
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketReplicationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketTaggingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketTaggingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketTaggingHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketTaggingHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketTagging: Hashable, Sendable, XML.Coded {
        public var tagSet: [Amazon.S3.Tag]

        public init(tagSet: [Amazon.S3.Tag]) {
            self.tagSet = tagSet
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketTaggingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketWebsiteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketWebsiteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketWebsiteHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketWebsiteHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketWebsite: Hashable, Sendable, XML.Coded {
        public var errorDocument: Amazon.S3.ErrorDocument?
        public var indexDocument: Amazon.S3.IndexDocument?
        public var redirectAllRequestsTo: Amazon.S3.RedirectAllRequestsTo?
        public var routingRules: [Amazon.S3.RoutingRule]?

        public init(
            errorDocument: Amazon.S3.ErrorDocument? = nil,
            indexDocument: Amazon.S3.IndexDocument? = nil,
            redirectAllRequestsTo: Amazon.S3.RedirectAllRequestsTo? = nil,
            routingRules: [Amazon.S3.RoutingRule]? = nil
        ) {
            self.errorDocument = errorDocument
            self.indexDocument = indexDocument
            self.redirectAllRequestsTo = redirectAllRequestsTo
            self.routingRules = routingRules
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketWebsiteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteObjectQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var mfa: String?
        public var requestPayer: String?
        public var bypassGovernanceRetention: Bool?
        public var expectedBucketOwner: String?
        public var ifMatch: String?
        public var ifMatchLastModifiedTime: String?
        public var ifMatchSize: Int64?

        public init(
            mfa: String? = nil,
            requestPayer: String? = nil,
            bypassGovernanceRetention: Bool? = nil,
            expectedBucketOwner: String? = nil,
            ifMatch: String? = nil,
            ifMatchLastModifiedTime: String? = nil,
            ifMatchSize: Int64? = nil
        ) {
            self.mfa = mfa
            self.requestPayer = requestPayer
            self.bypassGovernanceRetention = bypassGovernanceRetention
            self.expectedBucketOwner = expectedBucketOwner
            self.ifMatch = ifMatch
            self.ifMatchLastModifiedTime = ifMatchLastModifiedTime
            self.ifMatchSize = ifMatchSize
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutObjectAnnotationQuery: Hashable, Sendable, Form.Coded {
        @Named("annotationName")
        public var annotationName: String
        @Named("versionId")
        public var versionId: String?

        public init(annotationName: String, versionId: String? = nil) {
            self.annotationName = annotationName
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutObjectAnnotationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var objectIfMatch: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectAnnotationHeaders.Values.ChecksumAlgorithm?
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
        public var contentMd5: String?
        public var requestPayer: String?
        public var expectedBucketOwner: String?

        public init(
            objectIfMatch: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectAnnotationHeaders.Values.ChecksumAlgorithm? = nil,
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
            contentMd5: String? = nil,
            requestPayer: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.objectIfMatch = objectIfMatch
            self.checksumAlgorithm = checksumAlgorithm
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
            self.contentMd5 = contentMd5
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteObjectAnnotationQuery: Hashable, Sendable, Form.Coded {
        @Named("annotationName")
        public var annotationName: String
        @Named("versionId")
        public var versionId: String?

        public init(annotationName: String, versionId: String? = nil) {
            self.annotationName = annotationName
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteObjectAnnotationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var expectedBucketOwner: String?
        public var objectIfMatch: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil, objectIfMatch: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.objectIfMatch = objectIfMatch
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetObjectTaggingQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetObjectTaggingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?
        public var requestPayer: String?

        public init(expectedBucketOwner: String? = nil, requestPayer: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
            self.requestPayer = requestPayer
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutObjectTaggingQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutObjectTaggingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectTaggingHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?
        public var requestPayer: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectTaggingHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil,
            requestPayer: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
            self.requestPayer = requestPayer
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutObjectTagging: Hashable, Sendable, XML.Coded {
        public var tagSet: [Amazon.S3.Tag]

        public init(tagSet: [Amazon.S3.Tag]) {
            self.tagSet = tagSet
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteObjectTaggingQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteObjectTaggingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteObjectsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var mfa: String?
        public var requestPayer: String?
        public var bypassGovernanceRetention: Bool?
        public var expectedBucketOwner: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.DeleteObjectsHeaders.Values.ChecksumAlgorithm?

        public init(
            mfa: String? = nil,
            requestPayer: String? = nil,
            bypassGovernanceRetention: Bool? = nil,
            expectedBucketOwner: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.DeleteObjectsHeaders.Values.ChecksumAlgorithm? = nil
        ) {
            self.mfa = mfa
            self.requestPayer = requestPayer
            self.bypassGovernanceRetention = bypassGovernanceRetention
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumAlgorithm = checksumAlgorithm
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteObjects: Hashable, Sendable, XML.Coded {
        public var objects: [Amazon.S3.ObjectIdentifier]
        public var quiet: Bool?

        public init(objects: [Amazon.S3.ObjectIdentifier], quiet: Bool? = nil) {
            self.objects = objects
            self.quiet = quiet
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetPublicAccessBlockHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutPublicAccessBlockHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutPublicAccessBlock: Hashable, Sendable, XML.Coded {
        public var blockPublicAcls: Bool?
        public var ignorePublicAcls: Bool?
        public var blockPublicPolicy: Bool?
        public var restrictPublicBuckets: Bool?

        public init(blockPublicAcls: Bool? = nil, ignorePublicAcls: Bool? = nil, blockPublicPolicy: Bool? = nil, restrictPublicBuckets: Bool? = nil) {
            self.blockPublicAcls = blockPublicAcls
            self.ignorePublicAcls = ignorePublicAcls
            self.blockPublicPolicy = blockPublicPolicy
            self.restrictPublicBuckets = restrictPublicBuckets
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeletePublicAccessBlockHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketAbacHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketAbacHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAbacHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAbacHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketAbac: Hashable, Sendable, XML.Coded {
        public var status: AmazonS3Contracts1.Request.PutBucketAbac.Status?

        public init(status: AmazonS3Contracts1.Request.PutBucketAbac.Status? = nil) {
            self.status = status
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketAccelerateConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?
        public var requestPayer: String?

        public init(expectedBucketOwner: String? = nil, requestPayer: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
            self.requestPayer = requestPayer
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketAccelerateConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders.Values.ChecksumAlgorithm?

        public init(expectedBucketOwner: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders.Values.ChecksumAlgorithm? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumAlgorithm = checksumAlgorithm
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketAccelerateConfiguration: Hashable, Sendable, XML.Coded {
        public var status: AmazonS3Contracts1.Request.PutBucketAccelerateConfiguration.Status?

        public init(status: AmazonS3Contracts1.Request.PutBucketAccelerateConfiguration.Status? = nil) {
            self.status = status
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketAclHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketAclHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acl: AmazonS3Contracts1.Request.PutBucketAclHeaders.Values.Acl?
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAclHeaders.Values.ChecksumAlgorithm?
        public var grantFullControl: String?
        public var grantRead: String?
        public var grantReadAcp: String?
        public var grantWrite: String?
        public var grantWriteAcp: String?
        public var expectedBucketOwner: String?

        public init(
            acl: AmazonS3Contracts1.Request.PutBucketAclHeaders.Values.Acl? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAclHeaders.Values.ChecksumAlgorithm? = nil,
            grantFullControl: String? = nil,
            grantRead: String? = nil,
            grantReadAcp: String? = nil,
            grantWrite: String? = nil,
            grantWriteAcp: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.acl = acl
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.grantFullControl = grantFullControl
            self.grantRead = grantRead
            self.grantReadAcp = grantReadAcp
            self.grantWrite = grantWrite
            self.grantWriteAcp = grantWriteAcp
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBucketAnalyticsConfigurationQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketAnalyticsConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketDefaultStorageClassHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketDefaultStorageClassHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketDefaultStorageClass: Hashable, Sendable, XML.Coded {
        public var defaultStorageClass: AmazonS3Contracts1.Request.PutBucketDefaultStorageClass.DefaultStorageClass

        public init(defaultStorageClass: AmazonS3Contracts1.Request.PutBucketDefaultStorageClass.DefaultStorageClass) {
            self.defaultStorageClass = defaultStorageClass
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBucketIntelligentTieringConfigurationQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketIntelligentTieringConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBucketInventoryConfigurationQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketInventoryConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketLocationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketLoggingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketLoggingHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketLoggingHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketLoggingHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketLogging: Hashable, Sendable, XML.Coded {
        public var loggingEnabled: Amazon.S3.LoggingEnabled?

        public init(loggingEnabled: Amazon.S3.LoggingEnabled? = nil) {
            self.loggingEnabled = loggingEnabled
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBucketMetricsConfigurationQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketMetricsConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketNotificationConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketNotificationConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?
        public var skipDestinationValidation: Bool?

        public init(expectedBucketOwner: String? = nil, skipDestinationValidation: Bool? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
            self.skipDestinationValidation = skipDestinationValidation
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketNotificationConfiguration: Hashable, Sendable, XML.Coded {
        public var topicConfigurations: [Amazon.S3.TopicConfiguration]?
        public var queueConfigurations: [Amazon.S3.QueueConfiguration]?
        public var lambdaFunctionConfigurations: [Amazon.S3.LambdaFunctionConfiguration]?
        public var eventBridgeConfiguration: XML?

        public init(
            topicConfigurations: [Amazon.S3.TopicConfiguration]? = nil,
            queueConfigurations: [Amazon.S3.QueueConfiguration]? = nil,
            lambdaFunctionConfigurations: [Amazon.S3.LambdaFunctionConfiguration]? = nil,
            eventBridgeConfiguration: XML? = nil
        ) {
            self.topicConfigurations = topicConfigurations
            self.queueConfigurations = queueConfigurations
            self.lambdaFunctionConfigurations = lambdaFunctionConfigurations
            self.eventBridgeConfiguration = eventBridgeConfiguration
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketPolicyStatusHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketRequestPaymentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketRequestPaymentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketRequestPayment: Hashable, Sendable, XML.Coded {
        public var payer: AmazonS3Contracts1.Request.PutBucketRequestPayment.Payer

        public init(payer: AmazonS3Contracts1.Request.PutBucketRequestPayment.Payer) {
            self.payer = payer
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetBucketVersioningHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketVersioningHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketVersioningHeaders.Values.ChecksumAlgorithm?
        public var mfa: String?
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketVersioningHeaders.Values.ChecksumAlgorithm? = nil,
            mfa: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.mfa = mfa
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutBucketVersioning: Hashable, Sendable, XML.Coded {
        public var mfaDelete: AmazonS3Contracts1.Request.PutBucketVersioning.MFADelete?
        public var status: AmazonS3Contracts1.Request.PutBucketVersioning.Status?

        public init(mfaDelete: AmazonS3Contracts1.Request.PutBucketVersioning.MFADelete? = nil, status: AmazonS3Contracts1.Request.PutBucketVersioning.Status? = nil) {
            self.mfaDelete = mfaDelete
            self.status = status
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetObjectQuery: Hashable, Sendable, Form.Coded {
        @Named("response-cache-control")
        public var responseCacheControl: String?
        @Named("response-content-disposition")
        public var responseContentDisposition: String?
        @Named("response-content-encoding")
        public var responseContentEncoding: String?
        @Named("response-content-language")
        public var responseContentLanguage: String?
        @Named("response-content-type")
        public var responseContentType: String?
        @Named("response-expires")
        public var responseExpires: String?
        @Named("versionId")
        public var versionId: String?
        @Named("partNumber")
        public var partNumber: Int32?

        public init(
            responseCacheControl: String? = nil,
            responseContentDisposition: String? = nil,
            responseContentEncoding: String? = nil,
            responseContentLanguage: String? = nil,
            responseContentType: String? = nil,
            responseExpires: String? = nil,
            versionId: String? = nil,
            partNumber: Int32? = nil
        ) {
            self.responseCacheControl = responseCacheControl
            self.responseContentDisposition = responseContentDisposition
            self.responseContentEncoding = responseContentEncoding
            self.responseContentLanguage = responseContentLanguage
            self.responseContentType = responseContentType
            self.responseExpires = responseExpires
            self.versionId = versionId
            self.partNumber = partNumber
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?
        public var ifModifiedSince: String?
        public var ifNoneMatch: String?
        public var ifUnmodifiedSince: String?
        public var range: String?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKey: String?
        public var sseCustomerKeyMd5: String?
        public var requestPayer: String?
        public var expectedBucketOwner: String?
        public var checksumMode: String?

        public init(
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
        ) {
            self.ifMatch = ifMatch
            self.ifModifiedSince = ifModifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.range = range
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumMode = checksumMode
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetObjectAclQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetObjectAclHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var expectedBucketOwner: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutObjectAclQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutObjectAclHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acl: AmazonS3Contracts1.Request.PutObjectAclHeaders.Values.Acl?
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectAclHeaders.Values.ChecksumAlgorithm?
        public var grantFullControl: String?
        public var grantRead: String?
        public var grantReadAcp: String?
        public var grantWrite: String?
        public var grantWriteAcp: String?
        public var requestPayer: String?
        public var expectedBucketOwner: String?

        public init(
            acl: AmazonS3Contracts1.Request.PutObjectAclHeaders.Values.Acl? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectAclHeaders.Values.ChecksumAlgorithm? = nil,
            grantFullControl: String? = nil,
            grantRead: String? = nil,
            grantReadAcp: String? = nil,
            grantWrite: String? = nil,
            grantWriteAcp: String? = nil,
            requestPayer: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.acl = acl
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.grantFullControl = grantFullControl
            self.grantRead = grantRead
            self.grantReadAcp = grantReadAcp
            self.grantWrite = grantWrite
            self.grantWriteAcp = grantWriteAcp
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetObjectAnnotationQuery: Hashable, Sendable, Form.Coded {
        @Named("annotationName")
        public var annotationName: String
        @Named("versionId")
        public var versionId: String?

        public init(annotationName: String, versionId: String? = nil) {
            self.annotationName = annotationName
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetObjectAnnotationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var expectedBucketOwner: String?
        public var checksumMode: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil, checksumMode: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumMode = checksumMode
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetObjectAttributesQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetObjectAttributesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var objectAttributes: [AmazonS3Contracts1.Request.GetObjectAttributesHeaders.Values.ObjectAttributes]
        public var maxParts: Int32?
        public var partNumberMarker: String?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKey: String?
        public var sseCustomerKeyMd5: String?
        public var requestPayer: String?
        public var expectedBucketOwner: String?

        public init(
            objectAttributes: [AmazonS3Contracts1.Request.GetObjectAttributesHeaders.Values.ObjectAttributes],
            maxParts: Int32? = nil,
            partNumberMarker: String? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKey: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            requestPayer: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.objectAttributes = objectAttributes
            self.maxParts = maxParts
            self.partNumberMarker = partNumberMarker
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetObjectLegalHoldQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetObjectLegalHoldHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var expectedBucketOwner: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutObjectLegalHoldQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutObjectLegalHoldHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(
            requestPayer: String? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.requestPayer = requestPayer
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetObjectLockConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutObjectLockConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var token: String?
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectLockConfigurationHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(
            requestPayer: String? = nil,
            token: String? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectLockConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.requestPayer = requestPayer
            self.token = token
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetObjectRetentionQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetObjectRetentionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var expectedBucketOwner: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutObjectRetentionQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutObjectRetentionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var bypassGovernanceRetention: Bool?
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectRetentionHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(
            requestPayer: String? = nil,
            bypassGovernanceRetention: Bool? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectRetentionHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.requestPayer = requestPayer
            self.bypassGovernanceRetention = bypassGovernanceRetention
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetObjectTorrentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var expectedBucketOwner: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPartQuery: Hashable, Sendable, Form.Coded {
        @Named("uploadId")
        public var uploadId: String
        @Named("partNumber")
        public var partNumber: Int32

        public init(uploadId: String, partNumber: Int32) {
            self.uploadId = uploadId
            self.partNumber = partNumber
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct GetPartHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var range: String?
        public var requestPayer: String?
        public var expectedBucketOwner: String?
        public var checksumMode: String?

        public init(range: String? = nil, requestPayer: String? = nil, expectedBucketOwner: String? = nil, checksumMode: String? = nil) {
            self.range = range
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumMode = checksumMode
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBucketAnalyticsConfigurationsQuery: Hashable, Sendable, Form.Coded {
        @Named("continuation-token")
        public var continuationToken: String?

        public init(continuationToken: String? = nil) {
            self.continuationToken = continuationToken
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct ListBucketAnalyticsConfigurationsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBucketIntelligentTieringConfigurationsQuery: Hashable, Sendable, Form.Coded {
        @Named("continuation-token")
        public var continuationToken: String?

        public init(continuationToken: String? = nil) {
            self.continuationToken = continuationToken
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct ListBucketIntelligentTieringConfigurationsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBucketInventoryConfigurationsQuery: Hashable, Sendable, Form.Coded {
        @Named("continuation-token")
        public var continuationToken: String?

        public init(continuationToken: String? = nil) {
            self.continuationToken = continuationToken
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct ListBucketInventoryConfigurationsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBucketMetricsConfigurationsQuery: Hashable, Sendable, Form.Coded {
        @Named("continuation-token")
        public var continuationToken: String?

        public init(continuationToken: String? = nil) {
            self.continuationToken = continuationToken
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct ListBucketMetricsConfigurationsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBucketsQuery: Hashable, Sendable, Form.Coded {
        @Named("max-buckets")
        public var maxBuckets: Int32?
        @Named("continuation-token")
        public var continuationToken: String?
        public var prefix: String?
        @Named("bucket-region")
        public var bucketRegion: String?

        public init(maxBuckets: Int32? = nil, continuationToken: String? = nil, prefix: String? = nil, bucketRegion: String? = nil) {
            self.maxBuckets = maxBuckets
            self.continuationToken = continuationToken
            self.prefix = prefix
            self.bucketRegion = bucketRegion
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListDirectoryBucketsQuery: Hashable, Sendable, Form.Coded {
        @Named("continuation-token")
        public var continuationToken: String?
        @Named("max-directory-buckets")
        public var maxDirectoryBuckets: Int32?

        public init(continuationToken: String? = nil, maxDirectoryBuckets: Int32? = nil) {
            self.continuationToken = continuationToken
            self.maxDirectoryBuckets = maxDirectoryBuckets
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListMultipartUploadsQuery: Hashable, Sendable, Form.Coded {
        public var delimiter: String?
        @Named("encoding-type")
        public var encodingType: String?
        @Named("key-marker")
        public var keyMarker: String?
        @Named("max-uploads")
        public var maxUploads: Int32?
        public var prefix: String?
        @Named("upload-id-marker")
        public var uploadIdMarker: String?

        public init(delimiter: String? = nil, encodingType: String? = nil, keyMarker: String? = nil, maxUploads: Int32? = nil, prefix: String? = nil, uploadIdMarker: String? = nil) {
            self.delimiter = delimiter
            self.encodingType = encodingType
            self.keyMarker = keyMarker
            self.maxUploads = maxUploads
            self.prefix = prefix
            self.uploadIdMarker = uploadIdMarker
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct ListMultipartUploadsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?
        public var requestPayer: String?

        public init(expectedBucketOwner: String? = nil, requestPayer: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
            self.requestPayer = requestPayer
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListObjectAnnotationsQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?
        @Named("max-annotation-results")
        public var maxAnnotationResults: Int32?
        @Named("annotation-prefix")
        public var annotationPrefix: String?
        @Named("continuation-token")
        public var continuationToken: String?

        public init(versionId: String? = nil, maxAnnotationResults: Int32? = nil, annotationPrefix: String? = nil, continuationToken: String? = nil) {
            self.versionId = versionId
            self.maxAnnotationResults = maxAnnotationResults
            self.annotationPrefix = annotationPrefix
            self.continuationToken = continuationToken
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct ListObjectAnnotationsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var expectedBucketOwner: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListObjectVersionsQuery: Hashable, Sendable, Form.Coded {
        public var delimiter: String?
        @Named("encoding-type")
        public var encodingType: String?
        @Named("key-marker")
        public var keyMarker: String?
        @Named("max-keys")
        public var maxKeys: Int32?
        public var prefix: String?
        @Named("version-id-marker")
        public var versionIdMarker: String?

        public init(delimiter: String? = nil, encodingType: String? = nil, keyMarker: String? = nil, maxKeys: Int32? = nil, prefix: String? = nil, versionIdMarker: String? = nil) {
            self.delimiter = delimiter
            self.encodingType = encodingType
            self.keyMarker = keyMarker
            self.maxKeys = maxKeys
            self.prefix = prefix
            self.versionIdMarker = versionIdMarker
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct ListObjectVersionsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?
        public var requestPayer: String?
        public var optionalObjectAttributes: [String]?

        public init(expectedBucketOwner: String? = nil, requestPayer: String? = nil, optionalObjectAttributes: [String]? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
            self.requestPayer = requestPayer
            self.optionalObjectAttributes = optionalObjectAttributes
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListObjectsV2Query: Hashable, Sendable, Form.Coded {
        public var delimiter: String?
        @Named("encoding-type")
        public var encodingType: String?
        @Named("max-keys")
        public var maxKeys: Int32?
        public var prefix: String?
        @Named("continuation-token")
        public var continuationToken: String?
        @Named("fetch-owner")
        public var fetchOwner: Bool?
        @Named("start-after")
        public var startAfter: String?

        public init(
            delimiter: String? = nil,
            encodingType: String? = nil,
            maxKeys: Int32? = nil,
            prefix: String? = nil,
            continuationToken: String? = nil,
            fetchOwner: Bool? = nil,
            startAfter: String? = nil
        ) {
            self.delimiter = delimiter
            self.encodingType = encodingType
            self.maxKeys = maxKeys
            self.prefix = prefix
            self.continuationToken = continuationToken
            self.fetchOwner = fetchOwner
            self.startAfter = startAfter
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct ListObjectsV2Headers: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var expectedBucketOwner: String?
        public var optionalObjectAttributes: [String]?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil, optionalObjectAttributes: [String]? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.optionalObjectAttributes = optionalObjectAttributes
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListPartsQuery: Hashable, Sendable, Form.Coded {
        @Named("uploadId")
        public var uploadId: String
        @Named("max-parts")
        public var maxParts: Int32?
        @Named("part-number-marker")
        public var partNumberMarker: String?

        public init(uploadId: String, maxParts: Int32? = nil, partNumberMarker: String? = nil) {
            self.uploadId = uploadId
            self.maxParts = maxParts
            self.partNumberMarker = partNumberMarker
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct ListPartsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var expectedBucketOwner: String?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKey: String?
        public var sseCustomerKeyMd5: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil, sseCustomerAlgorithm: String? = nil, sseCustomerKey: String? = nil, sseCustomerKeyMd5: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct PutObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acl: AmazonS3Contracts1.Request.PutObjectHeaders.Values.Acl?
        public var cacheControl: String?
        public var contentDisposition: String?
        public var contentEncoding: String?
        public var contentLanguage: String?
        public var contentLength: Int64?
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ChecksumAlgorithm?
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
        public var expires: String?
        public var ifMatch: String?
        public var ifNoneMatch: String?
        public var grantFullControl: String?
        public var grantRead: String?
        public var grantReadAcp: String?
        public var grantWriteAcp: String?
        public var writeOffsetBytes: Int64?
        public var serverSideEncryption: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ServerSideEncryption?
        public var storageClass: AmazonS3Contracts1.Request.PutObjectHeaders.Values.StorageClass?
        public var websiteRedirectLocation: String?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKey: String?
        public var sseCustomerKeyMd5: String?
        public var sseKmsKeyId: String?
        public var sseKmsEncryptionContext: String?
        public var bucketKeyEnabled: Bool?
        public var requestPayer: String?
        public var tagging: String?
        public var objectLockMode: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockMode?
        public var objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var objectLockLegalHoldStatus: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockLegalHoldStatus?
        public var objectLockEventHold: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockEventHold?
        public var objectLockEventHoldDurationDays: Int32?
        public var objectLockEventHoldDurationYears: Int32?
        public var expectedBucketOwner: String?
        public var metadata: [String: String]

        public init(
            acl: AmazonS3Contracts1.Request.PutObjectHeaders.Values.Acl? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentLength: Int64? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ChecksumAlgorithm? = nil,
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
            expires: String? = nil,
            ifMatch: String? = nil,
            ifNoneMatch: String? = nil,
            grantFullControl: String? = nil,
            grantRead: String? = nil,
            grantReadAcp: String? = nil,
            grantWriteAcp: String? = nil,
            writeOffsetBytes: Int64? = nil,
            serverSideEncryption: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ServerSideEncryption? = nil,
            storageClass: AmazonS3Contracts1.Request.PutObjectHeaders.Values.StorageClass? = nil,
            websiteRedirectLocation: String? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKey: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            sseKmsEncryptionContext: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            requestPayer: String? = nil,
            tagging: String? = nil,
            objectLockMode: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockMode? = nil,
            objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            objectLockLegalHoldStatus: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockLegalHoldStatus? = nil,
            objectLockEventHold: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockEventHold? = nil,
            objectLockEventHoldDurationDays: Int32? = nil,
            objectLockEventHoldDurationYears: Int32? = nil,
            expectedBucketOwner: String? = nil,
            metadata: [String: String] = [:]
        ) {
            self.acl = acl
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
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
            self.expires = expires
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
            self.grantFullControl = grantFullControl
            self.grantRead = grantRead
            self.grantReadAcp = grantReadAcp
            self.grantWriteAcp = grantWriteAcp
            self.writeOffsetBytes = writeOffsetBytes
            self.serverSideEncryption = serverSideEncryption
            self.storageClass = storageClass
            self.websiteRedirectLocation = websiteRedirectLocation
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestPayer = requestPayer
            self.tagging = tagging
            self.objectLockMode = objectLockMode
            self.objectLockRetainUntilDate = objectLockRetainUntilDate
            self.objectLockLegalHoldStatus = objectLockLegalHoldStatus
            self.objectLockEventHold = objectLockEventHold
            self.objectLockEventHoldDurationDays = objectLockEventHoldDurationDays
            self.objectLockEventHoldDurationYears = objectLockEventHoldDurationYears
            self.expectedBucketOwner = expectedBucketOwner
            self.metadata = metadata
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct RenameObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var renameSource: String
        public var ifMatch: String?
        public var ifNoneMatch: String?
        public var ifModifiedSince: String?
        public var ifUnmodifiedSince: String?
        public var sourceIfMatch: String?
        public var sourceIfNoneMatch: String?
        public var sourceIfModifiedSince: String?
        public var sourceIfUnmodifiedSince: String?
        public var clientToken: String?

        public init(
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
        ) {
            self.renameSource = renameSource
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.clientToken = clientToken
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreObjectQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct RestoreObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.RestoreObjectHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(requestPayer: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.RestoreObjectHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.requestPayer = requestPayer
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct SelectObjectContentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKey: String?
        public var sseCustomerKeyMd5: String?
        public var expectedBucketOwner: String?

        public init(sseCustomerAlgorithm: String? = nil, sseCustomerKey: String? = nil, sseCustomerKeyMd5: String? = nil, expectedBucketOwner: String? = nil) {
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct SelectObjectContent: Hashable, Sendable, XML.Coded {
        public var expression: String
        public let expressionType: AmazonS3Contracts1.Request.SelectObjectContent.ExpressionType
        public var inputSerialization: Amazon.S3.InputSerialization
        public var outputSerialization: Amazon.S3.OutputSerialization
        public var requestProgress: Amazon.S3.RequestProgress?
        public var scanRange: Amazon.S3.ScanRange?

        public init(
            expression: String,
            inputSerialization: Amazon.S3.InputSerialization,
            outputSerialization: Amazon.S3.OutputSerialization,
            requestProgress: Amazon.S3.RequestProgress? = nil,
            scanRange: Amazon.S3.ScanRange? = nil
        ) {
            self.expression = expression
            self.inputSerialization = inputSerialization
            self.outputSerialization = outputSerialization
            self.requestProgress = requestProgress
            self.scanRange = scanRange
            self.expressionType = .sql
        }

        private init(
            expression: String,
            expressionType: AmazonS3Contracts1.Request.SelectObjectContent.ExpressionType,
            inputSerialization: Amazon.S3.InputSerialization,
            outputSerialization: Amazon.S3.OutputSerialization,
            requestProgress: Amazon.S3.RequestProgress?,
            scanRange: Amazon.S3.ScanRange?
        ) {
            self.expression = expression
            self.expressionType = expressionType
            self.inputSerialization = inputSerialization
            self.outputSerialization = outputSerialization
            self.requestProgress = requestProgress
            self.scanRange = scanRange
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct UpdateBucketMetadataAnnotationTableConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct UpdateBucketMetadataAnnotationTableConfiguration: Hashable, Sendable, XML.Coded {
        public var configurationState: AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfiguration.ConfigurationState
        public var encryptionConfiguration: Amazon.S3.MetadataTableEncryptionConfiguration?
        public var role: String?

        public init(
            configurationState: AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfiguration.ConfigurationState,
            encryptionConfiguration: Amazon.S3.MetadataTableEncryptionConfiguration? = nil,
            role: String? = nil
        ) {
            self.configurationState = configurationState
            self.encryptionConfiguration = encryptionConfiguration
            self.role = role
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct UpdateBucketMetadataInventoryTableConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct UpdateBucketMetadataInventoryTableConfiguration: Hashable, Sendable, XML.Coded {
        public var configurationState: AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfiguration.ConfigurationState
        public var encryptionConfiguration: Amazon.S3.MetadataTableEncryptionConfiguration?

        public init(
            configurationState: AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfiguration.ConfigurationState,
            encryptionConfiguration: Amazon.S3.MetadataTableEncryptionConfiguration? = nil
        ) {
            self.configurationState = configurationState
            self.encryptionConfiguration = encryptionConfiguration
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct UpdateBucketMetadataJournalTableConfigurationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders.Values.ChecksumAlgorithm?
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct UpdateBucketMetadataJournalTableConfiguration: Hashable, Sendable, XML.Coded {
        public var recordExpiration: Amazon.S3.RecordExpiration

        public init(recordExpiration: Amazon.S3.RecordExpiration) {
            self.recordExpiration = recordExpiration
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateObjectEncryptionQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?

        public init(versionId: String? = nil) {
            self.versionId = versionId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct UpdateObjectEncryptionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var expectedBucketOwner: String?
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.UpdateObjectEncryptionHeaders.Values.ChecksumAlgorithm?

        public init(
            requestPayer: String? = nil,
            expectedBucketOwner: String? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.UpdateObjectEncryptionHeaders.Values.ChecksumAlgorithm? = nil
        ) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadPartQuery: Hashable, Sendable, Form.Coded {
        @Named("partNumber")
        public var partNumber: Int32
        @Named("uploadId")
        public var uploadId: String

        public init(partNumber: Int32, uploadId: String) {
            self.partNumber = partNumber
            self.uploadId = uploadId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct UploadPartHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentLength: Int64?
        public var contentMd5: String?
        public var checksumAlgorithm: AmazonS3Contracts1.Request.UploadPartHeaders.Values.ChecksumAlgorithm?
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
        public var sseCustomerKey: String?
        public var sseCustomerKeyMd5: String?
        public var requestPayer: String?
        public var expectedBucketOwner: String?

        public init(
            contentLength: Int64? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.UploadPartHeaders.Values.ChecksumAlgorithm? = nil,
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
            sseCustomerKey: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            requestPayer: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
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
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadPartCopyQuery: Hashable, Sendable, Form.Coded {
        @Named("partNumber")
        public var partNumber: Int32
        @Named("uploadId")
        public var uploadId: String

        public init(partNumber: Int32, uploadId: String) {
            self.partNumber = partNumber
            self.uploadId = uploadId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct UploadPartCopyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var copySource: String
        public var copySourceIfMatch: String?
        public var copySourceIfModifiedSince: String?
        public var copySourceIfNoneMatch: String?
        public var copySourceIfUnmodifiedSince: String?
        public var copySourceRange: String?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKey: String?
        public var sseCustomerKeyMd5: String?
        public var copySourceSseCustomerAlgorithm: String?
        public var copySourceSseCustomerKey: String?
        public var copySourceSseCustomerKeyMd5: String?
        public var requestPayer: String?
        public var expectedBucketOwner: String?
        public var expectedSourceBucketOwner: String?

        public init(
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
        ) {
            self.copySource = copySource
            self.copySourceIfMatch = copySourceIfMatch
            self.copySourceIfModifiedSince = copySourceIfModifiedSince
            self.copySourceIfNoneMatch = copySourceIfNoneMatch
            self.copySourceIfUnmodifiedSince = copySourceIfUnmodifiedSince
            self.copySourceRange = copySourceRange
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.copySourceSseCustomerAlgorithm = copySourceSseCustomerAlgorithm
            self.copySourceSseCustomerKey = copySourceSseCustomerKey
            self.copySourceSseCustomerKeyMd5 = copySourceSseCustomerKeyMd5
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.expectedSourceBucketOwner = expectedSourceBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CompleteMultipartUploadQuery: Hashable, Sendable, Form.Coded {
        @Named("uploadId")
        public var uploadId: String

        public init(uploadId: String) {
            self.uploadId = uploadId
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct CompleteMultipartUploadHeaders: Hashable, Sendable, HTTP.Header.Record {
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
        public var checksumType: AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders.Values.ChecksumType?
        public var mpuObjectSize: Int64?
        public var requestPayer: String?
        public var expectedBucketOwner: String?
        public var ifMatch: String?
        public var ifNoneMatch: String?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKey: String?
        public var sseCustomerKeyMd5: String?

        public init(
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
            checksumType: AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders.Values.ChecksumType? = nil,
            mpuObjectSize: Int64? = nil,
            requestPayer: String? = nil,
            expectedBucketOwner: String? = nil,
            ifMatch: String? = nil,
            ifNoneMatch: String? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKey: String? = nil,
            sseCustomerKeyMd5: String? = nil
        ) {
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
            self.mpuObjectSize = mpuObjectSize
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadObjectQuery: Hashable, Sendable, Form.Coded {
        @Named("response-cache-control")
        public var responseCacheControl: String?
        @Named("response-content-disposition")
        public var responseContentDisposition: String?
        @Named("response-content-encoding")
        public var responseContentEncoding: String?
        @Named("response-content-language")
        public var responseContentLanguage: String?
        @Named("response-content-type")
        public var responseContentType: String?
        @Named("response-expires")
        public var responseExpires: String?
        @Named("versionId")
        public var versionId: String?
        @Named("partNumber")
        public var partNumber: Int32?

        public init(
            responseCacheControl: String? = nil,
            responseContentDisposition: String? = nil,
            responseContentEncoding: String? = nil,
            responseContentLanguage: String? = nil,
            responseContentType: String? = nil,
            responseExpires: String? = nil,
            versionId: String? = nil,
            partNumber: Int32? = nil
        ) {
            self.responseCacheControl = responseCacheControl
            self.responseContentDisposition = responseContentDisposition
            self.responseContentEncoding = responseContentEncoding
            self.responseContentLanguage = responseContentLanguage
            self.responseContentType = responseContentType
            self.responseExpires = responseExpires
            self.versionId = versionId
            self.partNumber = partNumber
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct HeadObjectHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?
        public var ifModifiedSince: String?
        public var ifNoneMatch: String?
        public var ifUnmodifiedSince: String?
        public var range: String?
        public var sseCustomerAlgorithm: String?
        public var sseCustomerKey: String?
        public var sseCustomerKeyMd5: String?
        public var requestPayer: String?
        public var expectedBucketOwner: String?
        public var checksumMode: String?

        public init(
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
        ) {
            self.ifMatch = ifMatch
            self.ifModifiedSince = ifModifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.range = range
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumMode = checksumMode
        }
    }
}

extension AmazonS3Contracts1.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListObjectsQuery: Hashable, Sendable, Form.Coded {
        public var delimiter: String?
        @Named("encoding-type")
        public var encodingType: String?
        public var marker: String?
        @Named("max-keys")
        public var maxKeys: Int32?
        public var prefix: String?

        public init(delimiter: String? = nil, encodingType: String? = nil, marker: String? = nil, maxKeys: Int32? = nil, prefix: String? = nil) {
            self.delimiter = delimiter
            self.encodingType = encodingType
            self.marker = marker
            self.maxKeys = maxKeys
            self.prefix = prefix
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct ListObjectsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestPayer: String?
        public var expectedBucketOwner: String?
        public var optionalObjectAttributes: [String]?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil, optionalObjectAttributes: [String]? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.optionalObjectAttributes = optionalObjectAttributes
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct CreateBucketHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acl: AmazonS3Contracts1.Request.CreateBucketHeaders.Values.Acl?
        public var grantFullControl: String?
        public var grantRead: String?
        public var grantReadAcp: String?
        public var grantWrite: String?
        public var grantWriteAcp: String?
        public var objectLockEnabledForBucket: Bool?
        public var objectOwnership: AmazonS3Contracts1.Request.CreateBucketHeaders.Values.ObjectOwnership?
        public var bucketNamespace: AmazonS3Contracts1.Request.CreateBucketHeaders.Values.BucketNamespace?

        public init(
            acl: AmazonS3Contracts1.Request.CreateBucketHeaders.Values.Acl? = nil,
            grantFullControl: String? = nil,
            grantRead: String? = nil,
            grantReadAcp: String? = nil,
            grantWrite: String? = nil,
            grantWriteAcp: String? = nil,
            objectLockEnabledForBucket: Bool? = nil,
            objectOwnership: AmazonS3Contracts1.Request.CreateBucketHeaders.Values.ObjectOwnership? = nil,
            bucketNamespace: AmazonS3Contracts1.Request.CreateBucketHeaders.Values.BucketNamespace? = nil
        ) {
            self.acl = acl
            self.grantFullControl = grantFullControl
            self.grantRead = grantRead
            self.grantReadAcp = grantReadAcp
            self.grantWrite = grantWrite
            self.grantWriteAcp = grantWriteAcp
            self.objectLockEnabledForBucket = objectLockEnabledForBucket
            self.objectOwnership = objectOwnership
            self.bucketNamespace = bucketNamespace
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct DeleteBucketHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request {
    public struct HeadBucketHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.AbortMultipartUploadHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-expected-bucket-owner", "x-amz-if-match-initiated-time"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, expectedBucketOwner: values.expectedBucketOwner, ifMatchInitiatedTime: values.ifMatchInitiatedTime)
    }

    public var values: Values { .init(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, ifMatchInitiatedTime: ifMatchInitiatedTime) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.AbortMultipartUploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-if-match-initiated-time")
        public var ifMatchInitiatedTime: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil, ifMatchInitiatedTime: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.ifMatchInitiatedTime = ifMatchInitiatedTime
        }
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values.Acl {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values.MetadataDirective {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values.TaggingDirective {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values.AnnotationDirective {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ServerSideEncryption {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values.StorageClass {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockMode {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockLegalHoldStatus {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockEventHold {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values {
    public enum Acl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `private`
        case publicRead = "public-read"
        case publicReadWrite = "public-read-write"
        case authenticatedRead = "authenticated-read"
        case awsExecRead = "aws-exec-read"
        case bucketOwnerRead = "bucket-owner-read"
        case bucketOwnerFullControl = "bucket-owner-full-control"
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values {
    public enum MetadataDirective: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case copy = "COPY"
        case replace = "REPLACE"
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values {
    public enum TaggingDirective: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case copy = "COPY"
        case replace = "REPLACE"
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values {
    public enum AnnotationDirective: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case copy = "COPY"
        case exclude = "EXCLUDE"
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values {
    public enum ServerSideEncryption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aes256 = "AES256"
        case awsFsx = "aws:fsx"
        case awsBackup = "aws:backup"
        case awsKms = "aws:kms"
        case awsKmsDsse = "aws:kms:dsse"
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values {
    public enum StorageClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard = "STANDARD"
        case reducedRedundancy = "REDUCED_REDUNDANCY"
        case standardIa = "STANDARD_IA"
        case onezoneIa = "ONEZONE_IA"
        case intelligentTiering = "INTELLIGENT_TIERING"
        case glacier = "GLACIER"
        case deepArchive = "DEEP_ARCHIVE"
        case outposts = "OUTPOSTS"
        case glacierIr = "GLACIER_IR"
        case snow = "SNOW"
        case expressOnezone = "EXPRESS_ONEZONE"
        case fsxOpenzfs = "FSX_OPENZFS"
        case fsxOntap = "FSX_ONTAP"
        case awsBackupWarm = "AWS_BACKUP_WARM"
        case awsBackupLowCostWarm = "AWS_BACKUP_LOW_COST_WARM"
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values {
    public enum ObjectLockMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case governance = "GOVERNANCE"
        case compliance = "COMPLIANCE"
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values {
    public enum ObjectLockLegalHoldStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on = "ON"
        case off = "OFF"
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values {
    public enum ObjectLockEventHold: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on = "ON"
        case off = "OFF"
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "acl": acl as Any,
                "cacheControl": cacheControl as Any,
                "checksumAlgorithm": checksumAlgorithm as Any,
                "contentDisposition": contentDisposition as Any,
                "contentEncoding": contentEncoding as Any,
                "contentLanguage": contentLanguage as Any,
                "copySourceIfMatch": copySourceIfMatch as Any,
                "copySourceIfModifiedSince": copySourceIfModifiedSince as Any,
                "copySourceIfNoneMatch": copySourceIfNoneMatch as Any,
                "copySourceIfUnmodifiedSince": copySourceIfUnmodifiedSince as Any,
                "expires": expires as Any,
                "grantFullControl": grantFullControl as Any,
                "grantRead": grantRead as Any,
                "grantReadAcp": grantReadAcp as Any,
                "grantWriteAcp": grantWriteAcp as Any,
                "ifMatch": ifMatch as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "metadataDirective": metadataDirective as Any,
                "taggingDirective": taggingDirective as Any,
                "annotationDirective": annotationDirective as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "storageClass": storageClass as Any,
                "websiteRedirectLocation": websiteRedirectLocation as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "copySourceSseCustomerAlgorithm": copySourceSseCustomerAlgorithm as Any,
                "copySourceSseCustomerKey": copySourceSseCustomerKey.map { _ in "hidden" } as Any,
                "copySourceSseCustomerKeyMd5": copySourceSseCustomerKeyMd5 as Any,
                "requestPayer": requestPayer as Any,
                "tagging": tagging as Any,
                "objectLockMode": objectLockMode as Any,
                "objectLockRetainUntilDate": objectLockRetainUntilDate as Any,
                "objectLockLegalHoldStatus": objectLockLegalHoldStatus as Any,
                "objectLockEventHold": objectLockEventHold as Any,
                "objectLockEventHoldDurationDays": objectLockEventHoldDurationDays as Any,
                "objectLockEventHoldDurationYears": objectLockEventHoldDurationYears as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "expectedSourceBucketOwner": expectedSourceBucketOwner as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders {
    public static var names: [String] {
        [
            "x-amz-acl",
            "Cache-Control",
            "x-amz-checksum-algorithm",
            "Content-Disposition",
            "Content-Encoding",
            "Content-Language",
            "x-amz-copy-source",
            "x-amz-copy-source-if-match",
            "x-amz-copy-source-if-modified-since",
            "x-amz-copy-source-if-none-match",
            "x-amz-copy-source-if-unmodified-since",
            "Expires",
            "x-amz-grant-full-control",
            "x-amz-grant-read",
            "x-amz-grant-read-acp",
            "x-amz-grant-write-acp",
            "If-Match",
            "If-None-Match",
            "x-amz-metadata-directive",
            "x-amz-tagging-directive",
            "x-amz-object-annotation-directive",
            "x-amz-server-side-encryption",
            "x-amz-storage-class",
            "x-amz-website-redirect-location",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-context",
            "x-amz-server-side-encryption-bucket-key-enabled",
            "x-amz-copy-source-server-side-encryption-customer-algorithm",
            "x-amz-copy-source-server-side-encryption-customer-key",
            "x-amz-copy-source-server-side-encryption-customer-key-MD5",
            "x-amz-request-payer",
            "x-amz-tagging",
            "x-amz-object-lock-mode",
            "x-amz-object-lock-retain-until-date",
            "x-amz-object-lock-legal-hold",
            "x-amz-object-lock-event-hold",
            "x-amz-object-lock-event-hold-duration-days",
            "x-amz-object-lock-event-hold-duration-years",
            "x-amz-expected-bucket-owner",
            "x-amz-source-expected-bucket-owner",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-amz-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            copySource: values.copySource,
            acl: values.acl,
            cacheControl: values.cacheControl,
            checksumAlgorithm: values.checksumAlgorithm,
            contentDisposition: values.contentDisposition,
            contentEncoding: values.contentEncoding,
            contentLanguage: values.contentLanguage,
            copySourceIfMatch: values.copySourceIfMatch,
            copySourceIfModifiedSince: values.copySourceIfModifiedSince,
            copySourceIfNoneMatch: values.copySourceIfNoneMatch,
            copySourceIfUnmodifiedSince: values.copySourceIfUnmodifiedSince,
            expires: values.expires,
            grantFullControl: values.grantFullControl,
            grantRead: values.grantRead,
            grantReadAcp: values.grantReadAcp,
            grantWriteAcp: values.grantWriteAcp,
            ifMatch: values.ifMatch,
            ifNoneMatch: values.ifNoneMatch,
            metadataDirective: values.metadataDirective,
            taggingDirective: values.taggingDirective,
            annotationDirective: values.annotationDirective,
            serverSideEncryption: values.serverSideEncryption,
            storageClass: values.storageClass,
            websiteRedirectLocation: values.websiteRedirectLocation,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKey: values.sseCustomerKey,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            sseKmsKeyId: values.sseKmsKeyId,
            sseKmsEncryptionContext: values.sseKmsEncryptionContext,
            bucketKeyEnabled: values.bucketKeyEnabled,
            copySourceSseCustomerAlgorithm: values.copySourceSseCustomerAlgorithm,
            copySourceSseCustomerKey: values.copySourceSseCustomerKey,
            copySourceSseCustomerKeyMd5: values.copySourceSseCustomerKeyMd5,
            requestPayer: values.requestPayer,
            tagging: values.tagging,
            objectLockMode: values.objectLockMode,
            objectLockRetainUntilDate: values.objectLockRetainUntilDate,
            objectLockLegalHoldStatus: values.objectLockLegalHoldStatus,
            objectLockEventHold: values.objectLockEventHold,
            objectLockEventHoldDurationDays: values.objectLockEventHoldDurationDays,
            objectLockEventHoldDurationYears: values.objectLockEventHoldDurationYears,
            expectedBucketOwner: values.expectedBucketOwner,
            expectedSourceBucketOwner: values.expectedSourceBucketOwner,
            metadata: prefixed["x-amz-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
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
            expectedSourceBucketOwner: expectedSourceBucketOwner
        )
    }

    public var prefixed: [String: [String: String]] { ["x-amz-meta-": metadata] }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-copy-source")
        public var copySource: String
        @Named("x-amz-acl")
        public var acl: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.Acl?
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("x-amz-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ChecksumAlgorithm?
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Content-Encoding")
        public var contentEncoding: String?
        @Named("Content-Language")
        public var contentLanguage: String?
        @Named("x-amz-copy-source-if-match")
        public var copySourceIfMatch: String?
        @Named("x-amz-copy-source-if-modified-since")
        public var copySourceIfModifiedSince: String?
        @Named("x-amz-copy-source-if-none-match")
        public var copySourceIfNoneMatch: String?
        @Named("x-amz-copy-source-if-unmodified-since")
        public var copySourceIfUnmodifiedSince: String?
        @Named("Expires")
        public var expires: String?
        @Named("x-amz-grant-full-control")
        public var grantFullControl: String?
        @Named("x-amz-grant-read")
        public var grantRead: String?
        @Named("x-amz-grant-read-acp")
        public var grantReadAcp: String?
        @Named("x-amz-grant-write-acp")
        public var grantWriteAcp: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("x-amz-metadata-directive")
        public var metadataDirective: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.MetadataDirective?
        @Named("x-amz-tagging-directive")
        public var taggingDirective: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.TaggingDirective?
        @Named("x-amz-object-annotation-directive")
        public var annotationDirective: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.AnnotationDirective?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ServerSideEncryption?
        @Named("x-amz-storage-class")
        public var storageClass: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.StorageClass?
        @Named("x-amz-website-redirect-location")
        public var websiteRedirectLocation: String?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key")
        public var sseCustomerKey: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-context")
        public var sseKmsEncryptionContext: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?
        @Named("x-amz-copy-source-server-side-encryption-customer-algorithm")
        public var copySourceSseCustomerAlgorithm: String?
        @Named("x-amz-copy-source-server-side-encryption-customer-key")
        public var copySourceSseCustomerKey: String?
        @Named("x-amz-copy-source-server-side-encryption-customer-key-MD5")
        public var copySourceSseCustomerKeyMd5: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-tagging")
        public var tagging: String?
        @Named("x-amz-object-lock-mode")
        public var objectLockMode: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockMode?
        @Named("x-amz-object-lock-retain-until-date")
        public var objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("x-amz-object-lock-legal-hold")
        public var objectLockLegalHoldStatus: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockLegalHoldStatus?
        @Named("x-amz-object-lock-event-hold")
        public var objectLockEventHold: AmazonS3Contracts1.Request.CopyObjectHeaders.Values.ObjectLockEventHold?
        @Named("x-amz-object-lock-event-hold-duration-days")
        public var objectLockEventHoldDurationDays: Int32?
        @Named("x-amz-object-lock-event-hold-duration-years")
        public var objectLockEventHoldDurationYears: Int32?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-source-expected-bucket-owner")
        public var expectedSourceBucketOwner: String?

        public init(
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
            expectedSourceBucketOwner: String? = nil
        ) {
            self.copySource = copySource
            self.acl = acl
            self.cacheControl = cacheControl
            self.checksumAlgorithm = checksumAlgorithm
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.copySourceIfMatch = copySourceIfMatch
            self.copySourceIfModifiedSince = copySourceIfModifiedSince
            self.copySourceIfNoneMatch = copySourceIfNoneMatch
            self.copySourceIfUnmodifiedSince = copySourceIfUnmodifiedSince
            self.expires = expires
            self.grantFullControl = grantFullControl
            self.grantRead = grantRead
            self.grantReadAcp = grantReadAcp
            self.grantWriteAcp = grantWriteAcp
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
            self.metadataDirective = metadataDirective
            self.taggingDirective = taggingDirective
            self.annotationDirective = annotationDirective
            self.serverSideEncryption = serverSideEncryption
            self.storageClass = storageClass
            self.websiteRedirectLocation = websiteRedirectLocation
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
            self.copySourceSseCustomerAlgorithm = copySourceSseCustomerAlgorithm
            self.copySourceSseCustomerKey = copySourceSseCustomerKey
            self.copySourceSseCustomerKeyMd5 = copySourceSseCustomerKeyMd5
            self.requestPayer = requestPayer
            self.tagging = tagging
            self.objectLockMode = objectLockMode
            self.objectLockRetainUntilDate = objectLockRetainUntilDate
            self.objectLockLegalHoldStatus = objectLockLegalHoldStatus
            self.objectLockEventHold = objectLockEventHold
            self.objectLockEventHoldDurationDays = objectLockEventHoldDurationDays
            self.objectLockEventHoldDurationYears = objectLockEventHoldDurationYears
            self.expectedBucketOwner = expectedBucketOwner
            self.expectedSourceBucketOwner = expectedSourceBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.CopyObjectHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "acl": acl as Any,
                "cacheControl": cacheControl as Any,
                "checksumAlgorithm": checksumAlgorithm as Any,
                "contentDisposition": contentDisposition as Any,
                "contentEncoding": contentEncoding as Any,
                "contentLanguage": contentLanguage as Any,
                "copySourceIfMatch": copySourceIfMatch as Any,
                "copySourceIfModifiedSince": copySourceIfModifiedSince as Any,
                "copySourceIfNoneMatch": copySourceIfNoneMatch as Any,
                "copySourceIfUnmodifiedSince": copySourceIfUnmodifiedSince as Any,
                "expires": expires as Any,
                "grantFullControl": grantFullControl as Any,
                "grantRead": grantRead as Any,
                "grantReadAcp": grantReadAcp as Any,
                "grantWriteAcp": grantWriteAcp as Any,
                "ifMatch": ifMatch as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "metadataDirective": metadataDirective as Any,
                "taggingDirective": taggingDirective as Any,
                "annotationDirective": annotationDirective as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "storageClass": storageClass as Any,
                "websiteRedirectLocation": websiteRedirectLocation as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "copySourceSseCustomerAlgorithm": copySourceSseCustomerAlgorithm as Any,
                "copySourceSseCustomerKey": copySourceSseCustomerKey.map { _ in "hidden" } as Any,
                "copySourceSseCustomerKeyMd5": copySourceSseCustomerKeyMd5 as Any,
                "requestPayer": requestPayer as Any,
                "tagging": tagging as Any,
                "objectLockMode": objectLockMode as Any,
                "objectLockRetainUntilDate": objectLockRetainUntilDate as Any,
                "objectLockLegalHoldStatus": objectLockLegalHoldStatus as Any,
                "objectLockEventHold": objectLockEventHold as Any,
                "objectLockEventHoldDurationDays": objectLockEventHoldDurationDays as Any,
                "objectLockEventHoldDurationYears": objectLockEventHoldDurationYears as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "expectedSourceBucketOwner": expectedSourceBucketOwner as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.GetBucketMetadataConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketMetadataConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.CreateBucketMetadataConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.CreateBucketMetadataConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    journalTableConfiguration: try XML.Member("JournalTableConfiguration", Amazon.S3.JournalTableConfiguration.markup).required(in: xml),
                    inventoryTableConfiguration: try XML.Member("InventoryTableConfiguration", Amazon.S3.InventoryTableConfiguration.markup).optional(in: xml),
                    annotationTableConfiguration: try XML.Member("AnnotationTableConfiguration", Amazon.S3.AnnotationTableConfiguration.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("JournalTableConfiguration", Amazon.S3.JournalTableConfiguration.markup).write(value.journalTableConfiguration, into: &xml)
                try XML.Member("InventoryTableConfiguration", Amazon.S3.InventoryTableConfiguration.markup).write(value.inventoryTableConfiguration, into: &xml)
                try XML.Member("AnnotationTableConfiguration", Amazon.S3.AnnotationTableConfiguration.markup).write(value.annotationTableConfiguration, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketMetadataConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketMetadataConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketMetadataTableConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketMetadataTableConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.CreateBucketMetadataTableConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.CreateBucketMetadataTableConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    s3TablesDestination: try XML.Member("S3TablesDestination", Amazon.S3.S3TablesDestination.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("S3TablesDestination", Amazon.S3.S3TablesDestination.markup).write(value.s3TablesDestination, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketMetadataTableConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketMetadataTableConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.Acl {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ServerSideEncryption {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.StorageClass {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockMode {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockLegalHoldStatus {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockEventHold {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ChecksumType {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values {
    public enum Acl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `private`
        case publicRead = "public-read"
        case publicReadWrite = "public-read-write"
        case authenticatedRead = "authenticated-read"
        case awsExecRead = "aws-exec-read"
        case bucketOwnerRead = "bucket-owner-read"
        case bucketOwnerFullControl = "bucket-owner-full-control"
    }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values {
    public enum ServerSideEncryption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aes256 = "AES256"
        case awsFsx = "aws:fsx"
        case awsBackup = "aws:backup"
        case awsKms = "aws:kms"
        case awsKmsDsse = "aws:kms:dsse"
    }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values {
    public enum StorageClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard = "STANDARD"
        case reducedRedundancy = "REDUCED_REDUNDANCY"
        case standardIa = "STANDARD_IA"
        case onezoneIa = "ONEZONE_IA"
        case intelligentTiering = "INTELLIGENT_TIERING"
        case glacier = "GLACIER"
        case deepArchive = "DEEP_ARCHIVE"
        case outposts = "OUTPOSTS"
        case glacierIr = "GLACIER_IR"
        case snow = "SNOW"
        case expressOnezone = "EXPRESS_ONEZONE"
        case fsxOpenzfs = "FSX_OPENZFS"
        case fsxOntap = "FSX_ONTAP"
        case awsBackupWarm = "AWS_BACKUP_WARM"
        case awsBackupLowCostWarm = "AWS_BACKUP_LOW_COST_WARM"
    }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values {
    public enum ObjectLockMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case governance = "GOVERNANCE"
        case compliance = "COMPLIANCE"
    }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values {
    public enum ObjectLockLegalHoldStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on = "ON"
        case off = "OFF"
    }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values {
    public enum ObjectLockEventHold: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on = "ON"
        case off = "OFF"
    }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values {
    public enum ChecksumType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case composite = "COMPOSITE"
        case fullObject = "FULL_OBJECT"
    }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "acl": acl as Any,
                "cacheControl": cacheControl as Any,
                "contentDisposition": contentDisposition as Any,
                "contentEncoding": contentEncoding as Any,
                "contentLanguage": contentLanguage as Any,
                "expires": expires as Any,
                "grantFullControl": grantFullControl as Any,
                "grantRead": grantRead as Any,
                "grantReadAcp": grantReadAcp as Any,
                "grantWriteAcp": grantWriteAcp as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "storageClass": storageClass as Any,
                "websiteRedirectLocation": websiteRedirectLocation as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestPayer": requestPayer as Any,
                "tagging": tagging as Any,
                "objectLockMode": objectLockMode as Any,
                "objectLockRetainUntilDate": objectLockRetainUntilDate as Any,
                "objectLockLegalHoldStatus": objectLockLegalHoldStatus as Any,
                "objectLockEventHold": objectLockEventHold as Any,
                "objectLockEventHoldDurationDays": objectLockEventHoldDurationDays as Any,
                "objectLockEventHoldDurationYears": objectLockEventHoldDurationYears as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "checksumAlgorithm": checksumAlgorithm as Any,
                "checksumType": checksumType as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders {
    public static var names: [String] {
        [
            "x-amz-acl",
            "Cache-Control",
            "Content-Disposition",
            "Content-Encoding",
            "Content-Language",
            "Expires",
            "x-amz-grant-full-control",
            "x-amz-grant-read",
            "x-amz-grant-read-acp",
            "x-amz-grant-write-acp",
            "x-amz-server-side-encryption",
            "x-amz-storage-class",
            "x-amz-website-redirect-location",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-context",
            "x-amz-server-side-encryption-bucket-key-enabled",
            "x-amz-request-payer",
            "x-amz-tagging",
            "x-amz-object-lock-mode",
            "x-amz-object-lock-retain-until-date",
            "x-amz-object-lock-legal-hold",
            "x-amz-object-lock-event-hold",
            "x-amz-object-lock-event-hold-duration-days",
            "x-amz-object-lock-event-hold-duration-years",
            "x-amz-expected-bucket-owner",
            "x-amz-checksum-algorithm",
            "x-amz-checksum-type",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-amz-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            acl: values.acl,
            cacheControl: values.cacheControl,
            contentDisposition: values.contentDisposition,
            contentEncoding: values.contentEncoding,
            contentLanguage: values.contentLanguage,
            expires: values.expires,
            grantFullControl: values.grantFullControl,
            grantRead: values.grantRead,
            grantReadAcp: values.grantReadAcp,
            grantWriteAcp: values.grantWriteAcp,
            serverSideEncryption: values.serverSideEncryption,
            storageClass: values.storageClass,
            websiteRedirectLocation: values.websiteRedirectLocation,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKey: values.sseCustomerKey,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            sseKmsKeyId: values.sseKmsKeyId,
            sseKmsEncryptionContext: values.sseKmsEncryptionContext,
            bucketKeyEnabled: values.bucketKeyEnabled,
            requestPayer: values.requestPayer,
            tagging: values.tagging,
            objectLockMode: values.objectLockMode,
            objectLockRetainUntilDate: values.objectLockRetainUntilDate,
            objectLockLegalHoldStatus: values.objectLockLegalHoldStatus,
            objectLockEventHold: values.objectLockEventHold,
            objectLockEventHoldDurationDays: values.objectLockEventHoldDurationDays,
            objectLockEventHoldDurationYears: values.objectLockEventHoldDurationYears,
            expectedBucketOwner: values.expectedBucketOwner,
            checksumAlgorithm: values.checksumAlgorithm,
            checksumType: values.checksumType,
            metadata: prefixed["x-amz-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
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
            checksumType: checksumType
        )
    }

    public var prefixed: [String: [String: String]] { ["x-amz-meta-": metadata] }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-acl")
        public var acl: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.Acl?
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Content-Encoding")
        public var contentEncoding: String?
        @Named("Content-Language")
        public var contentLanguage: String?
        @Named("Expires")
        public var expires: String?
        @Named("x-amz-grant-full-control")
        public var grantFullControl: String?
        @Named("x-amz-grant-read")
        public var grantRead: String?
        @Named("x-amz-grant-read-acp")
        public var grantReadAcp: String?
        @Named("x-amz-grant-write-acp")
        public var grantWriteAcp: String?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ServerSideEncryption?
        @Named("x-amz-storage-class")
        public var storageClass: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.StorageClass?
        @Named("x-amz-website-redirect-location")
        public var websiteRedirectLocation: String?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key")
        public var sseCustomerKey: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-context")
        public var sseKmsEncryptionContext: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-tagging")
        public var tagging: String?
        @Named("x-amz-object-lock-mode")
        public var objectLockMode: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockMode?
        @Named("x-amz-object-lock-retain-until-date")
        public var objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("x-amz-object-lock-legal-hold")
        public var objectLockLegalHoldStatus: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockLegalHoldStatus?
        @Named("x-amz-object-lock-event-hold")
        public var objectLockEventHold: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ObjectLockEventHold?
        @Named("x-amz-object-lock-event-hold-duration-days")
        public var objectLockEventHoldDurationDays: Int32?
        @Named("x-amz-object-lock-event-hold-duration-years")
        public var objectLockEventHoldDurationYears: Int32?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-checksum-type")
        public var checksumType: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ChecksumType?

        public init(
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
            checksumType: AmazonS3Contracts1.Request.CreateMultipartUploadHeaders.Values.ChecksumType? = nil
        ) {
            self.acl = acl
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.expires = expires
            self.grantFullControl = grantFullControl
            self.grantRead = grantRead
            self.grantReadAcp = grantReadAcp
            self.grantWriteAcp = grantWriteAcp
            self.serverSideEncryption = serverSideEncryption
            self.storageClass = storageClass
            self.websiteRedirectLocation = websiteRedirectLocation
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestPayer = requestPayer
            self.tagging = tagging
            self.objectLockMode = objectLockMode
            self.objectLockRetainUntilDate = objectLockRetainUntilDate
            self.objectLockLegalHoldStatus = objectLockLegalHoldStatus
            self.objectLockEventHold = objectLockEventHold
            self.objectLockEventHoldDurationDays = objectLockEventHoldDurationDays
            self.objectLockEventHoldDurationYears = objectLockEventHoldDurationYears
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumAlgorithm = checksumAlgorithm
            self.checksumType = checksumType
        }
    }
}

extension AmazonS3Contracts1.Request.CreateMultipartUploadHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "acl": acl as Any,
                "cacheControl": cacheControl as Any,
                "contentDisposition": contentDisposition as Any,
                "contentEncoding": contentEncoding as Any,
                "contentLanguage": contentLanguage as Any,
                "expires": expires as Any,
                "grantFullControl": grantFullControl as Any,
                "grantRead": grantRead as Any,
                "grantReadAcp": grantReadAcp as Any,
                "grantWriteAcp": grantWriteAcp as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "storageClass": storageClass as Any,
                "websiteRedirectLocation": websiteRedirectLocation as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestPayer": requestPayer as Any,
                "tagging": tagging as Any,
                "objectLockMode": objectLockMode as Any,
                "objectLockRetainUntilDate": objectLockRetainUntilDate as Any,
                "objectLockLegalHoldStatus": objectLockLegalHoldStatus as Any,
                "objectLockEventHold": objectLockEventHold as Any,
                "objectLockEventHoldDurationDays": objectLockEventHoldDurationDays as Any,
                "objectLockEventHoldDurationYears": objectLockEventHoldDurationYears as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "checksumAlgorithm": checksumAlgorithm as Any,
                "checksumType": checksumType as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.CreateSessionHeaders.Values.SessionMode {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateSessionHeaders.Values.ServerSideEncryption {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateSessionHeaders.Values {
    public enum SessionMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case readOnly = "ReadOnly"
        case readWrite = "ReadWrite"
    }
}

extension AmazonS3Contracts1.Request.CreateSessionHeaders.Values {
    public enum ServerSideEncryption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aes256 = "AES256"
        case awsFsx = "aws:fsx"
        case awsBackup = "aws:backup"
        case awsKms = "aws:kms"
        case awsKmsDsse = "aws:kms:dsse"
    }
}

extension AmazonS3Contracts1.Request.CreateSessionHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "sessionMode": sessionMode as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.CreateSessionHeaders {
    public static var names: [String] {
        [
            "x-amz-create-session-mode",
            "x-amz-server-side-encryption",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-context",
            "x-amz-server-side-encryption-bucket-key-enabled",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            sessionMode: values.sessionMode,
            serverSideEncryption: values.serverSideEncryption,
            sseKmsKeyId: values.sseKmsKeyId,
            sseKmsEncryptionContext: values.sseKmsEncryptionContext,
            bucketKeyEnabled: values.bucketKeyEnabled
        )
    }

    public var values: Values {
        .init(sessionMode: sessionMode, serverSideEncryption: serverSideEncryption, sseKmsKeyId: sseKmsKeyId, sseKmsEncryptionContext: sseKmsEncryptionContext, bucketKeyEnabled: bucketKeyEnabled)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.CreateSessionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-create-session-mode")
        public var sessionMode: AmazonS3Contracts1.Request.CreateSessionHeaders.Values.SessionMode?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts1.Request.CreateSessionHeaders.Values.ServerSideEncryption?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-context")
        public var sseKmsEncryptionContext: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?

        public init(
            sessionMode: AmazonS3Contracts1.Request.CreateSessionHeaders.Values.SessionMode? = nil,
            serverSideEncryption: AmazonS3Contracts1.Request.CreateSessionHeaders.Values.ServerSideEncryption? = nil,
            sseKmsKeyId: String? = nil,
            sseKmsEncryptionContext: String? = nil,
            bucketKeyEnabled: Bool? = nil
        ) {
            self.sessionMode = sessionMode
            self.serverSideEncryption = serverSideEncryption
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
        }
    }
}

extension AmazonS3Contracts1.Request.CreateSessionHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "sessionMode": sessionMode as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.PutBucketAnalyticsConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketAnalyticsConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketAnalyticsConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    id: try XML.Member("Id", String.markup).required(in: xml),
                    storageClassAnalysis: try XML.Member("StorageClassAnalysis", Amazon.S3.StorageClassAnalysis.markup).required(in: xml),
                    filter: try XML.Member("Filter", Amazon.S3.AnalyticsFilter.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Id", String.markup).write(value.id, into: &xml)
                try XML.Member("Filter", Amazon.S3.AnalyticsFilter.markup).write(value.filter, into: &xml)
                try XML.Member("StorageClassAnalysis", Amazon.S3.StorageClassAnalysis.markup).write(value.storageClassAnalysis, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketAnalyticsConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketAnalyticsConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketCorsHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketCorsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketCorsHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketCorsHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketCorsHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketCorsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketCorsHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketCorsHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketCors {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    corsRules: try XML.Member(each: "CORSRule", Amazon.S3.CORSRule.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "CORSRule", Amazon.S3.CORSRule.markup).write(value.corsRules, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketCorsHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketCorsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketEncryptionHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketEncryptionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketEncryptionHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketEncryptionHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketEncryptionHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketEncryptionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketEncryptionHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketEncryptionHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketEncryption {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    rules: try XML.Member(each: "Rule", Amazon.S3.ServerSideEncryptionRule.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "Rule", Amazon.S3.ServerSideEncryptionRule.markup).write(value.rules, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketEncryptionHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketEncryptionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfiguration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Enabled": .enabled
            case "Disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "Enabled"
        case .disabled: "Disabled"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    id: try XML.Member("Id", String.markup).required(in: xml),
                    status: try XML.Member("Status", AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfiguration.Status.markup).required(in: xml),
                    tierings: try XML.Member(each: "Tiering", Amazon.S3.Tiering.markup).required(in: xml),
                    filter: try XML.Member("Filter", Amazon.S3.IntelligentTieringFilter.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Id", String.markup).write(value.id, into: &xml)
                try XML.Member("Filter", Amazon.S3.IntelligentTieringFilter.markup).write(value.filter, into: &xml)
                try XML.Member("Status", AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfiguration.Status.markup).write(value.status, into: &xml)
                try XML.Member(each: "Tiering", Amazon.S3.Tiering.markup).write(value.tierings, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.PutBucketIntelligentTieringConfiguration {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketIntelligentTieringConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketIntelligentTieringConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketInventoryConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketInventoryConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketInventoryConfiguration.IncludedObjectVersions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "All": .all
            case "Current": .current
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "All"
        case .current: "Current"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketInventoryConfiguration.OptionalFields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Size": .size
            case "LastModifiedDate": .lastModifiedDate
            case "StorageClass": .storageClass
            case "ETag": .eTag
            case "IsMultipartUploaded": .isMultipartUploaded
            case "ReplicationStatus": .replicationStatus
            case "EncryptionStatus": .encryptionStatus
            case "ObjectLockRetainUntilDate": .objectLockRetainUntilDate
            case "ObjectLockMode": .objectLockMode
            case "ObjectLockLegalHoldStatus": .objectLockLegalHoldStatus
            case "ObjectLockEventHoldStatus": .objectLockEventHoldStatus
            case "ObjectLockEventHoldDuration": .objectLockEventHoldDuration
            case "IntelligentTieringAccessTier": .intelligentTieringAccessTier
            case "BucketKeyStatus": .bucketKeyStatus
            case "ChecksumAlgorithm": .checksumAlgorithm
            case "ObjectAccessControlList": .objectAccessControlList
            case "ObjectOwner": .objectOwner
            case "LifecycleExpirationDate": .lifecycleExpirationDate
            case "IntelligentTieringReferenceDate": .intelligentTieringReferenceDate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .size: "Size"
        case .lastModifiedDate: "LastModifiedDate"
        case .storageClass: "StorageClass"
        case .eTag: "ETag"
        case .isMultipartUploaded: "IsMultipartUploaded"
        case .replicationStatus: "ReplicationStatus"
        case .encryptionStatus: "EncryptionStatus"
        case .objectLockRetainUntilDate: "ObjectLockRetainUntilDate"
        case .objectLockMode: "ObjectLockMode"
        case .objectLockLegalHoldStatus: "ObjectLockLegalHoldStatus"
        case .objectLockEventHoldStatus: "ObjectLockEventHoldStatus"
        case .objectLockEventHoldDuration: "ObjectLockEventHoldDuration"
        case .intelligentTieringAccessTier: "IntelligentTieringAccessTier"
        case .bucketKeyStatus: "BucketKeyStatus"
        case .checksumAlgorithm: "ChecksumAlgorithm"
        case .objectAccessControlList: "ObjectAccessControlList"
        case .objectOwner: "ObjectOwner"
        case .lifecycleExpirationDate: "LifecycleExpirationDate"
        case .intelligentTieringReferenceDate: "IntelligentTieringReferenceDate"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketInventoryConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    destination: try XML.Member("Destination", Amazon.S3.InventoryDestination.markup).required(in: xml),
                    isEnabled: try XML.Member("IsEnabled", Bool.markup).required(in: xml),
                    id: try XML.Member("Id", String.markup).required(in: xml),
                    includedObjectVersions: try XML.Member("IncludedObjectVersions", AmazonS3Contracts1.Request.PutBucketInventoryConfiguration.IncludedObjectVersions.markup).required(in: xml),
                    schedule: try XML.Member("Schedule", Amazon.S3.InventorySchedule.markup).required(in: xml),
                    filter: try XML.Member("Filter", Amazon.S3.InventoryFilter.markup).optional(in: xml),
                    optionalFields: try XML.Member("OptionalFields", XML.Coder.list("Field", AmazonS3Contracts1.Request.PutBucketInventoryConfiguration.OptionalFields.markup)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Destination", Amazon.S3.InventoryDestination.markup).write(value.destination, into: &xml)
                try XML.Member("IsEnabled", Bool.markup).write(value.isEnabled, into: &xml)
                try XML.Member("Filter", Amazon.S3.InventoryFilter.markup).write(value.filter, into: &xml)
                try XML.Member("Id", String.markup).write(value.id, into: &xml)
                try XML.Member("IncludedObjectVersions", AmazonS3Contracts1.Request.PutBucketInventoryConfiguration.IncludedObjectVersions.markup).write(value.includedObjectVersions, into: &xml)
                try XML.Member("OptionalFields", XML.Coder.list("Field", AmazonS3Contracts1.Request.PutBucketInventoryConfiguration.OptionalFields.markup)).write(value.optionalFields, into: &xml)
                try XML.Member("Schedule", Amazon.S3.InventorySchedule.markup).write(value.schedule, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.PutBucketInventoryConfiguration {
    public enum IncludedObjectVersions: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case current
        case other(String)
    }
}

extension AmazonS3Contracts1.Request.PutBucketInventoryConfiguration {
    public enum OptionalFields: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case size
        case lastModifiedDate
        case storageClass
        case eTag
        case isMultipartUploaded
        case replicationStatus
        case encryptionStatus
        case objectLockRetainUntilDate
        case objectLockMode
        case objectLockLegalHoldStatus
        case objectLockEventHoldStatus
        case objectLockEventHoldDuration
        case intelligentTieringAccessTier
        case bucketKeyStatus
        case checksumAlgorithm
        case objectAccessControlList
        case objectOwner
        case lifecycleExpirationDate
        case intelligentTieringReferenceDate
        case other(String)
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketInventoryConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketInventoryConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketLifecycleConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketLifecycleConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.Values {
    public enum TransitionDefaultMinimumObjectSize: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case variesByStorageClass = "varies_by_storage_class"
        case allStorageClasses128K = "all_storage_classes_128K"
    }
}

extension AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders {
    public static var names: [String] { ["x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner", "x-amz-transition-default-minimum-object-size"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner, transitionDefaultMinimumObjectSize: values.transitionDefaultMinimumObjectSize)
    }

    public var values: Values { .init(checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner, transitionDefaultMinimumObjectSize: transitionDefaultMinimumObjectSize) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-transition-default-minimum-object-size")
        public var transitionDefaultMinimumObjectSize: AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize?

        public init(
            checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil,
            transitionDefaultMinimumObjectSize: AmazonS3Contracts1.Request.PutBucketLifecycleConfigurationHeaders.Values.TransitionDefaultMinimumObjectSize? = nil
        ) {
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
            self.transitionDefaultMinimumObjectSize = transitionDefaultMinimumObjectSize
        }
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketLifecycleHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketLifecycleHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketMetricsConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketMetricsConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketMetricsConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    id: try XML.Member("Id", String.markup).required(in: xml),
                    filter: try XML.Member("Filter", Amazon.S3.MetricsFilter.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Id", String.markup).write(value.id, into: &xml)
                try XML.Member("Filter", Amazon.S3.MetricsFilter.markup).write(value.filter, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketMetricsConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketMetricsConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketOwnershipControlsHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketOwnershipControlsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-expected-bucket-owner", "x-amz-sdk-checksum-algorithm"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, expectedBucketOwner: values.expectedBucketOwner, checksumAlgorithm: values.checksumAlgorithm)
    }

    public var values: Values { .init(contentMd5: contentMd5, expectedBucketOwner: expectedBucketOwner, checksumAlgorithm: checksumAlgorithm) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders.Values.ChecksumAlgorithm?

        public init(contentMd5: String? = nil, expectedBucketOwner: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketOwnershipControlsHeaders.Values.ChecksumAlgorithm? = nil) {
            self.contentMd5 = contentMd5
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumAlgorithm = checksumAlgorithm
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketOwnershipControls {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    rules: try XML.Member(each: "Rule", Amazon.S3.OwnershipControlsRule.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "Rule", Amazon.S3.OwnershipControlsRule.markup).write(value.rules, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketOwnershipControlsHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketOwnershipControlsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketPolicyHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketPolicyHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketPolicyHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketPolicyHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-confirm-remove-self-bucket-access", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentMd5: values.contentMd5,
            checksumAlgorithm: values.checksumAlgorithm,
            confirmRemoveSelfBucketAccess: values.confirmRemoveSelfBucketAccess,
            expectedBucketOwner: values.expectedBucketOwner
        )
    }

    public var values: Values {
        .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, confirmRemoveSelfBucketAccess: confirmRemoveSelfBucketAccess, expectedBucketOwner: expectedBucketOwner)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketPolicyHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-confirm-remove-self-bucket-access")
        public var confirmRemoveSelfBucketAccess: Bool?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketPolicyHeaders.Values.ChecksumAlgorithm? = nil,
            confirmRemoveSelfBucketAccess: Bool? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.confirmRemoveSelfBucketAccess = confirmRemoveSelfBucketAccess
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketPolicyHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketPolicyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketReplicationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketReplicationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketReplicationHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketReplicationHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketReplicationHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-bucket-object-lock-token", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, token: values.token, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, token: token, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketReplicationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketReplicationHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-bucket-object-lock-token")
        public var token: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketReplicationHeaders.Values.ChecksumAlgorithm? = nil,
            token: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.token = token
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketReplication {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    role: try XML.Member("Role", String.markup).required(in: xml),
                    rules: try XML.Member(each: "Rule", Amazon.S3.ReplicationRule.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Role", String.markup).write(value.role, into: &xml)
                try XML.Member(each: "Rule", Amazon.S3.ReplicationRule.markup).write(value.rules, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketReplicationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketReplicationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketTaggingHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketTaggingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketTaggingHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketTaggingHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketTaggingHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketTaggingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketTaggingHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketTaggingHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketTagging {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    tagSet: try XML.Member("TagSet", XML.Coder.list("Tag", Amazon.S3.Tag.markup)).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("TagSet", XML.Coder.list("Tag", Amazon.S3.Tag.markup)).write(value.tagSet, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketTaggingHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketTaggingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketWebsiteHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketWebsiteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketWebsiteHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketWebsiteHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketWebsiteHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketWebsiteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketWebsiteHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketWebsiteHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketWebsite {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    errorDocument: try XML.Member("ErrorDocument", Amazon.S3.ErrorDocument.markup).optional(in: xml),
                    indexDocument: try XML.Member("IndexDocument", Amazon.S3.IndexDocument.markup).optional(in: xml),
                    redirectAllRequestsTo: try XML.Member("RedirectAllRequestsTo", Amazon.S3.RedirectAllRequestsTo.markup).optional(in: xml),
                    routingRules: try XML.Member("RoutingRules", XML.Coder.list("RoutingRule", Amazon.S3.RoutingRule.markup)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ErrorDocument", Amazon.S3.ErrorDocument.markup).write(value.errorDocument, into: &xml)
                try XML.Member("IndexDocument", Amazon.S3.IndexDocument.markup).write(value.indexDocument, into: &xml)
                try XML.Member("RedirectAllRequestsTo", Amazon.S3.RedirectAllRequestsTo.markup).write(value.redirectAllRequestsTo, into: &xml)
                try XML.Member("RoutingRules", XML.Coder.list("RoutingRule", Amazon.S3.RoutingRule.markup)).write(value.routingRules, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketWebsiteHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketWebsiteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.DeleteObjectHeaders {
    public static var names: [String] {
        ["x-amz-mfa", "x-amz-request-payer", "x-amz-bypass-governance-retention", "x-amz-expected-bucket-owner", "If-Match", "x-amz-if-match-last-modified-time", "x-amz-if-match-size"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            mfa: values.mfa,
            requestPayer: values.requestPayer,
            bypassGovernanceRetention: values.bypassGovernanceRetention,
            expectedBucketOwner: values.expectedBucketOwner,
            ifMatch: values.ifMatch,
            ifMatchLastModifiedTime: values.ifMatchLastModifiedTime,
            ifMatchSize: values.ifMatchSize
        )
    }

    public var values: Values {
        .init(
            mfa: mfa,
            requestPayer: requestPayer,
            bypassGovernanceRetention: bypassGovernanceRetention,
            expectedBucketOwner: expectedBucketOwner,
            ifMatch: ifMatch,
            ifMatchLastModifiedTime: ifMatchLastModifiedTime,
            ifMatchSize: ifMatchSize
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-mfa")
        public var mfa: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-bypass-governance-retention")
        public var bypassGovernanceRetention: Bool?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("x-amz-if-match-last-modified-time")
        public var ifMatchLastModifiedTime: String?
        @Named("x-amz-if-match-size")
        public var ifMatchSize: Int64?

        public init(
            mfa: String? = nil,
            requestPayer: String? = nil,
            bypassGovernanceRetention: Bool? = nil,
            expectedBucketOwner: String? = nil,
            ifMatch: String? = nil,
            ifMatchLastModifiedTime: String? = nil,
            ifMatchSize: Int64? = nil
        ) {
            self.mfa = mfa
            self.requestPayer = requestPayer
            self.bypassGovernanceRetention = bypassGovernanceRetention
            self.expectedBucketOwner = expectedBucketOwner
            self.ifMatch = ifMatch
            self.ifMatchLastModifiedTime = ifMatchLastModifiedTime
            self.ifMatchSize = ifMatchSize
        }
    }
}

extension AmazonS3Contracts1.Request.PutObjectAnnotationHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectAnnotationHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutObjectAnnotationHeaders {
    public static var names: [String] {
        [
            "x-amz-object-if-match",
            "x-amz-sdk-checksum-algorithm",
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
            "Content-MD5",
            "x-amz-request-payer",
            "x-amz-expected-bucket-owner",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            objectIfMatch: values.objectIfMatch,
            checksumAlgorithm: values.checksumAlgorithm,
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
            contentMd5: values.contentMd5,
            requestPayer: values.requestPayer,
            expectedBucketOwner: values.expectedBucketOwner
        )
    }

    public var values: Values {
        .init(
            objectIfMatch: objectIfMatch,
            checksumAlgorithm: checksumAlgorithm,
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
            contentMd5: contentMd5,
            requestPayer: requestPayer,
            expectedBucketOwner: expectedBucketOwner
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutObjectAnnotationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-object-if-match")
        public var objectIfMatch: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectAnnotationHeaders.Values.ChecksumAlgorithm?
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
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            objectIfMatch: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectAnnotationHeaders.Values.ChecksumAlgorithm? = nil,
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
            contentMd5: String? = nil,
            requestPayer: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.objectIfMatch = objectIfMatch
            self.checksumAlgorithm = checksumAlgorithm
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
            self.contentMd5 = contentMd5
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.DeleteObjectAnnotationHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-expected-bucket-owner", "x-amz-object-if-match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, expectedBucketOwner: values.expectedBucketOwner, objectIfMatch: values.objectIfMatch)
    }

    public var values: Values { .init(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, objectIfMatch: objectIfMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteObjectAnnotationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-object-if-match")
        public var objectIfMatch: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil, objectIfMatch: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.objectIfMatch = objectIfMatch
        }
    }
}

extension AmazonS3Contracts1.Request.GetObjectTaggingHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner", "x-amz-request-payer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner, requestPayer: values.requestPayer)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetObjectTaggingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?

        public init(expectedBucketOwner: String? = nil, requestPayer: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
            self.requestPayer = requestPayer
        }
    }
}

extension AmazonS3Contracts1.Request.PutObjectTaggingHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectTaggingHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutObjectTaggingHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner", "x-amz-request-payer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner, requestPayer: values.requestPayer)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutObjectTaggingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectTaggingHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectTaggingHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil,
            requestPayer: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
            self.requestPayer = requestPayer
        }
    }
}

extension AmazonS3Contracts1.Request.PutObjectTagging {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    tagSet: try XML.Member("TagSet", XML.Coder.list("Tag", Amazon.S3.Tag.markup)).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("TagSet", XML.Coder.list("Tag", Amazon.S3.Tag.markup)).write(value.tagSet, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.DeleteObjectTaggingHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteObjectTaggingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.DeleteObjectsHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.DeleteObjectsHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.DeleteObjectsHeaders {
    public static var names: [String] { ["x-amz-mfa", "x-amz-request-payer", "x-amz-bypass-governance-retention", "x-amz-expected-bucket-owner", "x-amz-sdk-checksum-algorithm"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            mfa: values.mfa,
            requestPayer: values.requestPayer,
            bypassGovernanceRetention: values.bypassGovernanceRetention,
            expectedBucketOwner: values.expectedBucketOwner,
            checksumAlgorithm: values.checksumAlgorithm
        )
    }

    public var values: Values {
        .init(mfa: mfa, requestPayer: requestPayer, bypassGovernanceRetention: bypassGovernanceRetention, expectedBucketOwner: expectedBucketOwner, checksumAlgorithm: checksumAlgorithm)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteObjectsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-mfa")
        public var mfa: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-bypass-governance-retention")
        public var bypassGovernanceRetention: Bool?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.DeleteObjectsHeaders.Values.ChecksumAlgorithm?

        public init(
            mfa: String? = nil,
            requestPayer: String? = nil,
            bypassGovernanceRetention: Bool? = nil,
            expectedBucketOwner: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.DeleteObjectsHeaders.Values.ChecksumAlgorithm? = nil
        ) {
            self.mfa = mfa
            self.requestPayer = requestPayer
            self.bypassGovernanceRetention = bypassGovernanceRetention
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumAlgorithm = checksumAlgorithm
        }
    }
}

extension AmazonS3Contracts1.Request.DeleteObjects {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    objects: try XML.Member(each: "Object", Amazon.S3.ObjectIdentifier.markup).required(in: xml),
                    quiet: try XML.Member("Quiet", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "Object", Amazon.S3.ObjectIdentifier.markup).write(value.objects, into: &xml)
                try XML.Member("Quiet", Bool.markup).write(value.quiet, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.GetPublicAccessBlockHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetPublicAccessBlockHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutPublicAccessBlockHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutPublicAccessBlock {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    blockPublicAcls: try XML.Member("BlockPublicAcls", Bool.markup).optional(in: xml),
                    ignorePublicAcls: try XML.Member("IgnorePublicAcls", Bool.markup).optional(in: xml),
                    blockPublicPolicy: try XML.Member("BlockPublicPolicy", Bool.markup).optional(in: xml),
                    restrictPublicBuckets: try XML.Member("RestrictPublicBuckets", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("BlockPublicAcls", Bool.markup).write(value.blockPublicAcls, into: &xml)
                try XML.Member("IgnorePublicAcls", Bool.markup).write(value.ignorePublicAcls, into: &xml)
                try XML.Member("BlockPublicPolicy", Bool.markup).write(value.blockPublicPolicy, into: &xml)
                try XML.Member("RestrictPublicBuckets", Bool.markup).write(value.restrictPublicBuckets, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.DeletePublicAccessBlockHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeletePublicAccessBlockHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketAbacHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketAbacHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketAbacHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketAbacHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketAbacHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketAbacHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAbacHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAbacHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketAbac.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Enabled": .enabled
            case "Disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "Enabled"
        case .disabled: "Disabled"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketAbac {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    status: try XML.Member("Status", AmazonS3Contracts1.Request.PutBucketAbac.Status.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Status", AmazonS3Contracts1.Request.PutBucketAbac.Status.markup).write(value.status, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.PutBucketAbac {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension AmazonS3Contracts1.Request.GetBucketAccelerateConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner", "x-amz-request-payer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner, requestPayer: values.requestPayer)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketAccelerateConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?

        public init(expectedBucketOwner: String? = nil, requestPayer: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
            self.requestPayer = requestPayer
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner", "x-amz-sdk-checksum-algorithm"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner, checksumAlgorithm: values.checksumAlgorithm)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner, checksumAlgorithm: checksumAlgorithm) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders.Values.ChecksumAlgorithm?

        public init(expectedBucketOwner: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAccelerateConfigurationHeaders.Values.ChecksumAlgorithm? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumAlgorithm = checksumAlgorithm
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketAccelerateConfiguration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Enabled": .enabled
            case "Suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "Enabled"
        case .suspended: "Suspended"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketAccelerateConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    status: try XML.Member("Status", AmazonS3Contracts1.Request.PutBucketAccelerateConfiguration.Status.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Status", AmazonS3Contracts1.Request.PutBucketAccelerateConfiguration.Status.markup).write(value.status, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.PutBucketAccelerateConfiguration {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case suspended
        case other(String)
    }
}

extension AmazonS3Contracts1.Request.GetBucketAclHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketAclHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketAclHeaders.Values.Acl {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketAclHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketAclHeaders.Values {
    public enum Acl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `private`
        case publicRead = "public-read"
        case publicReadWrite = "public-read-write"
        case authenticatedRead = "authenticated-read"
    }
}

extension AmazonS3Contracts1.Request.PutBucketAclHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketAclHeaders {
    public static var names: [String] {
        [
            "x-amz-acl",
            "Content-MD5",
            "x-amz-sdk-checksum-algorithm",
            "x-amz-grant-full-control",
            "x-amz-grant-read",
            "x-amz-grant-read-acp",
            "x-amz-grant-write",
            "x-amz-grant-write-acp",
            "x-amz-expected-bucket-owner",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            acl: values.acl,
            contentMd5: values.contentMd5,
            checksumAlgorithm: values.checksumAlgorithm,
            grantFullControl: values.grantFullControl,
            grantRead: values.grantRead,
            grantReadAcp: values.grantReadAcp,
            grantWrite: values.grantWrite,
            grantWriteAcp: values.grantWriteAcp,
            expectedBucketOwner: values.expectedBucketOwner
        )
    }

    public var values: Values {
        .init(
            acl: acl,
            contentMd5: contentMd5,
            checksumAlgorithm: checksumAlgorithm,
            grantFullControl: grantFullControl,
            grantRead: grantRead,
            grantReadAcp: grantReadAcp,
            grantWrite: grantWrite,
            grantWriteAcp: grantWriteAcp,
            expectedBucketOwner: expectedBucketOwner
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketAclHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-acl")
        public var acl: AmazonS3Contracts1.Request.PutBucketAclHeaders.Values.Acl?
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAclHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-grant-full-control")
        public var grantFullControl: String?
        @Named("x-amz-grant-read")
        public var grantRead: String?
        @Named("x-amz-grant-read-acp")
        public var grantReadAcp: String?
        @Named("x-amz-grant-write")
        public var grantWrite: String?
        @Named("x-amz-grant-write-acp")
        public var grantWriteAcp: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            acl: AmazonS3Contracts1.Request.PutBucketAclHeaders.Values.Acl? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketAclHeaders.Values.ChecksumAlgorithm? = nil,
            grantFullControl: String? = nil,
            grantRead: String? = nil,
            grantReadAcp: String? = nil,
            grantWrite: String? = nil,
            grantWriteAcp: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.acl = acl
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.grantFullControl = grantFullControl
            self.grantRead = grantRead
            self.grantReadAcp = grantReadAcp
            self.grantWrite = grantWrite
            self.grantWriteAcp = grantWriteAcp
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketAnalyticsConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketAnalyticsConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketDefaultStorageClassHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketDefaultStorageClassHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketDefaultStorageClassHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketDefaultStorageClass.DefaultStorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "INTELLIGENT_TIERING": .intelligentTiering
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .intelligentTiering: "INTELLIGENT_TIERING"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketDefaultStorageClass {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    defaultStorageClass: try XML.Member("DefaultStorageClass", AmazonS3Contracts1.Request.PutBucketDefaultStorageClass.DefaultStorageClass.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("DefaultStorageClass", AmazonS3Contracts1.Request.PutBucketDefaultStorageClass.DefaultStorageClass.markup).write(value.defaultStorageClass, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.PutBucketDefaultStorageClass {
    public enum DefaultStorageClass: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case intelligentTiering
        case other(String)
    }
}

extension AmazonS3Contracts1.Request.GetBucketIntelligentTieringConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketIntelligentTieringConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketInventoryConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketInventoryConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketLocationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketLocationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketLoggingHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketLoggingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketLoggingHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketLoggingHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketLoggingHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketLoggingHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketLoggingHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketLoggingHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketLogging {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    loggingEnabled: try XML.Member("LoggingEnabled", Amazon.S3.LoggingEnabled.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("LoggingEnabled", Amazon.S3.LoggingEnabled.markup).write(value.loggingEnabled, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.GetBucketMetricsConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketMetricsConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketNotificationConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketNotificationConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketNotificationConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner", "x-amz-skip-destination-validation"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner, skipDestinationValidation: values.skipDestinationValidation)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner, skipDestinationValidation: skipDestinationValidation) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketNotificationConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-skip-destination-validation")
        public var skipDestinationValidation: Bool?

        public init(expectedBucketOwner: String? = nil, skipDestinationValidation: Bool? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
            self.skipDestinationValidation = skipDestinationValidation
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketNotificationConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    topicConfigurations: try XML.Member(each: "TopicConfiguration", Amazon.S3.TopicConfiguration.markup).optional(in: xml),
                    queueConfigurations: try XML.Member(each: "QueueConfiguration", Amazon.S3.QueueConfiguration.markup).optional(in: xml),
                    lambdaFunctionConfigurations: try XML.Member(each: "CloudFunctionConfiguration", Amazon.S3.LambdaFunctionConfiguration.markup).optional(in: xml),
                    eventBridgeConfiguration: try XML.Member("EventBridgeConfiguration", XML.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "TopicConfiguration", Amazon.S3.TopicConfiguration.markup).write(value.topicConfigurations, into: &xml)
                try XML.Member(each: "QueueConfiguration", Amazon.S3.QueueConfiguration.markup).write(value.queueConfigurations, into: &xml)
                try XML.Member(each: "CloudFunctionConfiguration", Amazon.S3.LambdaFunctionConfiguration.markup).write(value.lambdaFunctionConfigurations, into: &xml)
                try XML.Member("EventBridgeConfiguration", XML.markup).write(value.eventBridgeConfiguration, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.GetBucketPolicyStatusHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketPolicyStatusHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetBucketRequestPaymentHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketRequestPaymentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(contentMd5: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketRequestPaymentHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketRequestPayment.Payer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Requester": .requester
            case "BucketOwner": .bucketOwner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requester: "Requester"
        case .bucketOwner: "BucketOwner"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketRequestPayment {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    payer: try XML.Member("Payer", AmazonS3Contracts1.Request.PutBucketRequestPayment.Payer.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Payer", AmazonS3Contracts1.Request.PutBucketRequestPayment.Payer.markup).write(value.payer, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.PutBucketRequestPayment {
    public enum Payer: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case requester
        case bucketOwner
        case other(String)
    }
}

extension AmazonS3Contracts1.Request.GetBucketVersioningHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetBucketVersioningHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketVersioningHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutBucketVersioningHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutBucketVersioningHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-mfa", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, mfa: values.mfa, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, mfa: mfa, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutBucketVersioningHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketVersioningHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-mfa")
        public var mfa: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutBucketVersioningHeaders.Values.ChecksumAlgorithm? = nil,
            mfa: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.mfa = mfa
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketVersioning.MFADelete {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Enabled": .enabled
            case "Disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "Enabled"
        case .disabled: "Disabled"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketVersioning.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Enabled": .enabled
            case "Suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "Enabled"
        case .suspended: "Suspended"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts1.Request.PutBucketVersioning {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    mfaDelete: try XML.Member("MfaDelete", AmazonS3Contracts1.Request.PutBucketVersioning.MFADelete.markup).optional(in: xml),
                    status: try XML.Member("Status", AmazonS3Contracts1.Request.PutBucketVersioning.Status.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("MfaDelete", AmazonS3Contracts1.Request.PutBucketVersioning.MFADelete.markup).write(value.mfaDelete, into: &xml)
                try XML.Member("Status", AmazonS3Contracts1.Request.PutBucketVersioning.Status.markup).write(value.status, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.PutBucketVersioning {
    public enum MFADelete: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension AmazonS3Contracts1.Request.PutBucketVersioning {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case suspended
        case other(String)
    }
}

extension AmazonS3Contracts1.Request.GetObjectHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "ifMatch": ifMatch as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "range": range as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "checksumMode": checksumMode as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.GetObjectHeaders {
    public static var names: [String] {
        [
            "If-Match",
            "If-Modified-Since",
            "If-None-Match",
            "If-Unmodified-Since",
            "Range",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-request-payer",
            "x-amz-expected-bucket-owner",
            "x-amz-checksum-mode",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            ifMatch: values.ifMatch,
            ifModifiedSince: values.ifModifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            range: values.range,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKey: values.sseCustomerKey,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            requestPayer: values.requestPayer,
            expectedBucketOwner: values.expectedBucketOwner,
            checksumMode: values.checksumMode
        )
    }

    public var values: Values {
        .init(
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
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: String?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: String?
        @Named("Range")
        public var range: String?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key")
        public var sseCustomerKey: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-checksum-mode")
        public var checksumMode: String?

        public init(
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
        ) {
            self.ifMatch = ifMatch
            self.ifModifiedSince = ifModifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.range = range
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumMode = checksumMode
        }
    }
}

extension AmazonS3Contracts1.Request.GetObjectHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "ifMatch": ifMatch as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "range": range as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "checksumMode": checksumMode as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.GetObjectAclHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetObjectAclHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutObjectAclHeaders.Values.Acl {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectAclHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectAclHeaders.Values {
    public enum Acl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `private`
        case publicRead = "public-read"
        case publicReadWrite = "public-read-write"
        case authenticatedRead = "authenticated-read"
        case awsExecRead = "aws-exec-read"
        case bucketOwnerRead = "bucket-owner-read"
        case bucketOwnerFullControl = "bucket-owner-full-control"
    }
}

extension AmazonS3Contracts1.Request.PutObjectAclHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutObjectAclHeaders {
    public static var names: [String] {
        [
            "x-amz-acl",
            "Content-MD5",
            "x-amz-sdk-checksum-algorithm",
            "x-amz-grant-full-control",
            "x-amz-grant-read",
            "x-amz-grant-read-acp",
            "x-amz-grant-write",
            "x-amz-grant-write-acp",
            "x-amz-request-payer",
            "x-amz-expected-bucket-owner",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            acl: values.acl,
            contentMd5: values.contentMd5,
            checksumAlgorithm: values.checksumAlgorithm,
            grantFullControl: values.grantFullControl,
            grantRead: values.grantRead,
            grantReadAcp: values.grantReadAcp,
            grantWrite: values.grantWrite,
            grantWriteAcp: values.grantWriteAcp,
            requestPayer: values.requestPayer,
            expectedBucketOwner: values.expectedBucketOwner
        )
    }

    public var values: Values {
        .init(
            acl: acl,
            contentMd5: contentMd5,
            checksumAlgorithm: checksumAlgorithm,
            grantFullControl: grantFullControl,
            grantRead: grantRead,
            grantReadAcp: grantReadAcp,
            grantWrite: grantWrite,
            grantWriteAcp: grantWriteAcp,
            requestPayer: requestPayer,
            expectedBucketOwner: expectedBucketOwner
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutObjectAclHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-acl")
        public var acl: AmazonS3Contracts1.Request.PutObjectAclHeaders.Values.Acl?
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectAclHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-grant-full-control")
        public var grantFullControl: String?
        @Named("x-amz-grant-read")
        public var grantRead: String?
        @Named("x-amz-grant-read-acp")
        public var grantReadAcp: String?
        @Named("x-amz-grant-write")
        public var grantWrite: String?
        @Named("x-amz-grant-write-acp")
        public var grantWriteAcp: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            acl: AmazonS3Contracts1.Request.PutObjectAclHeaders.Values.Acl? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectAclHeaders.Values.ChecksumAlgorithm? = nil,
            grantFullControl: String? = nil,
            grantRead: String? = nil,
            grantReadAcp: String? = nil,
            grantWrite: String? = nil,
            grantWriteAcp: String? = nil,
            requestPayer: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.acl = acl
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.grantFullControl = grantFullControl
            self.grantRead = grantRead
            self.grantReadAcp = grantReadAcp
            self.grantWrite = grantWrite
            self.grantWriteAcp = grantWriteAcp
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetObjectAnnotationHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-expected-bucket-owner", "x-amz-checksum-mode"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, expectedBucketOwner: values.expectedBucketOwner, checksumMode: values.checksumMode)
    }

    public var values: Values { .init(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, checksumMode: checksumMode) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetObjectAnnotationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-checksum-mode")
        public var checksumMode: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil, checksumMode: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumMode = checksumMode
        }
    }
}

extension AmazonS3Contracts1.Request.GetObjectAttributesHeaders.Values.ObjectAttributes {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.GetObjectAttributesHeaders.Values {
    public enum ObjectAttributes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eTag = "ETag"
        case checksum = "Checksum"
        case objectParts = "ObjectParts"
        case storageClass = "StorageClass"
        case objectSize = "ObjectSize"
    }
}

extension AmazonS3Contracts1.Request.GetObjectAttributesHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "objectAttributes": objectAttributes as Any,
                "maxParts": maxParts as Any,
                "partNumberMarker": partNumberMarker as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.GetObjectAttributesHeaders {
    public static var names: [String] {
        [
            "x-amz-max-parts",
            "x-amz-part-number-marker",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-request-payer",
            "x-amz-expected-bucket-owner",
            "x-amz-object-attributes",
        ]
    }
    public static var lists: [String] { ["x-amz-object-attributes"] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            objectAttributes: values.objectAttributes,
            maxParts: values.maxParts,
            partNumberMarker: values.partNumberMarker,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKey: values.sseCustomerKey,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            requestPayer: values.requestPayer,
            expectedBucketOwner: values.expectedBucketOwner
        )
    }

    public var values: Values {
        .init(
            objectAttributes: objectAttributes,
            maxParts: maxParts,
            partNumberMarker: partNumberMarker,
            sseCustomerAlgorithm: sseCustomerAlgorithm,
            sseCustomerKey: sseCustomerKey,
            sseCustomerKeyMd5: sseCustomerKeyMd5,
            requestPayer: requestPayer,
            expectedBucketOwner: expectedBucketOwner
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetObjectAttributesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-object-attributes")
        public var objectAttributes: [AmazonS3Contracts1.Request.GetObjectAttributesHeaders.Values.ObjectAttributes]
        @Named("x-amz-max-parts")
        public var maxParts: Int32?
        @Named("x-amz-part-number-marker")
        public var partNumberMarker: String?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key")
        public var sseCustomerKey: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            objectAttributes: [AmazonS3Contracts1.Request.GetObjectAttributesHeaders.Values.ObjectAttributes],
            maxParts: Int32? = nil,
            partNumberMarker: String? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKey: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            requestPayer: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.objectAttributes = objectAttributes
            self.maxParts = maxParts
            self.partNumberMarker = partNumberMarker
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetObjectAttributesHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "objectAttributes": objectAttributes as Any,
                "maxParts": maxParts as Any,
                "partNumberMarker": partNumberMarker as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.GetObjectLegalHoldHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetObjectLegalHoldHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders {
    public static var names: [String] { ["x-amz-request-payer", "Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(requestPayer: requestPayer, contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            requestPayer: String? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectLegalHoldHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.requestPayer = requestPayer
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetObjectLockConfigurationHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetObjectLockConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutObjectLockConfigurationHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectLockConfigurationHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutObjectLockConfigurationHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-bucket-object-lock-token", "Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, token: values.token, contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(requestPayer: requestPayer, token: token, contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutObjectLockConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-bucket-object-lock-token")
        public var token: String?
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectLockConfigurationHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            requestPayer: String? = nil,
            token: String? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectLockConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.requestPayer = requestPayer
            self.token = token
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetObjectRetentionHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetObjectRetentionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutObjectRetentionHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectRetentionHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutObjectRetentionHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-bypass-governance-retention", "Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            requestPayer: values.requestPayer,
            bypassGovernanceRetention: values.bypassGovernanceRetention,
            contentMd5: values.contentMd5,
            checksumAlgorithm: values.checksumAlgorithm,
            expectedBucketOwner: values.expectedBucketOwner
        )
    }

    public var values: Values {
        .init(requestPayer: requestPayer, bypassGovernanceRetention: bypassGovernanceRetention, contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.PutObjectRetentionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-bypass-governance-retention")
        public var bypassGovernanceRetention: Bool?
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectRetentionHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            requestPayer: String? = nil,
            bypassGovernanceRetention: Bool? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectRetentionHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.requestPayer = requestPayer
            self.bypassGovernanceRetention = bypassGovernanceRetention
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetObjectTorrentHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetObjectTorrentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.GetPartHeaders {
    public static var names: [String] { ["Range", "x-amz-request-payer", "x-amz-expected-bucket-owner", "x-amz-checksum-mode"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range, requestPayer: values.requestPayer, expectedBucketOwner: values.expectedBucketOwner, checksumMode: values.checksumMode)
    }

    public var values: Values { .init(range: range, requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, checksumMode: checksumMode) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.GetPartHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-checksum-mode")
        public var checksumMode: String?

        public init(range: String? = nil, requestPayer: String? = nil, expectedBucketOwner: String? = nil, checksumMode: String? = nil) {
            self.range = range
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumMode = checksumMode
        }
    }
}

extension AmazonS3Contracts1.Request.ListBucketAnalyticsConfigurationsHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.ListBucketAnalyticsConfigurationsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.ListBucketIntelligentTieringConfigurationsHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.ListBucketIntelligentTieringConfigurationsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.ListBucketInventoryConfigurationsHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.ListBucketInventoryConfigurationsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.ListBucketMetricsConfigurationsHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.ListBucketMetricsConfigurationsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.ListMultipartUploadsHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner", "x-amz-request-payer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner, requestPayer: values.requestPayer)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.ListMultipartUploadsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?

        public init(expectedBucketOwner: String? = nil, requestPayer: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
            self.requestPayer = requestPayer
        }
    }
}

extension AmazonS3Contracts1.Request.ListObjectAnnotationsHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.ListObjectAnnotationsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.ListObjectVersionsHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner", "x-amz-request-payer", "x-amz-optional-object-attributes"] }
    public static var lists: [String] { ["x-amz-optional-object-attributes"] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner, requestPayer: values.requestPayer, optionalObjectAttributes: values.optionalObjectAttributes)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner, requestPayer: requestPayer, optionalObjectAttributes: optionalObjectAttributes) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.ListObjectVersionsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-optional-object-attributes")
        public var optionalObjectAttributes: [String]?

        public init(expectedBucketOwner: String? = nil, requestPayer: String? = nil, optionalObjectAttributes: [String]? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
            self.requestPayer = requestPayer
            self.optionalObjectAttributes = optionalObjectAttributes
        }
    }
}

extension AmazonS3Contracts1.Request.ListObjectsV2Headers {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-expected-bucket-owner", "x-amz-optional-object-attributes"] }
    public static var lists: [String] { ["x-amz-optional-object-attributes"] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, expectedBucketOwner: values.expectedBucketOwner, optionalObjectAttributes: values.optionalObjectAttributes)
    }

    public var values: Values { .init(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, optionalObjectAttributes: optionalObjectAttributes) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.ListObjectsV2Headers {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-optional-object-attributes")
        public var optionalObjectAttributes: [String]?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil, optionalObjectAttributes: [String]? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.optionalObjectAttributes = optionalObjectAttributes
        }
    }
}

extension AmazonS3Contracts1.Request.ListPartsHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.ListPartsHeaders {
    public static var names: [String] {
        [
            "x-amz-request-payer",
            "x-amz-expected-bucket-owner",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key",
            "x-amz-server-side-encryption-customer-key-MD5",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            requestPayer: values.requestPayer,
            expectedBucketOwner: values.expectedBucketOwner,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKey: values.sseCustomerKey,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5
        )
    }

    public var values: Values {
        .init(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, sseCustomerAlgorithm: sseCustomerAlgorithm, sseCustomerKey: sseCustomerKey, sseCustomerKeyMd5: sseCustomerKeyMd5)
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.ListPartsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key")
        public var sseCustomerKey: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil, sseCustomerAlgorithm: String? = nil, sseCustomerKey: String? = nil, sseCustomerKeyMd5: String? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
        }
    }
}

extension AmazonS3Contracts1.Request.ListPartsHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values.Acl {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values.ServerSideEncryption {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values.StorageClass {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockMode {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockLegalHoldStatus {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockEventHold {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values {
    public enum Acl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `private`
        case publicRead = "public-read"
        case publicReadWrite = "public-read-write"
        case authenticatedRead = "authenticated-read"
        case awsExecRead = "aws-exec-read"
        case bucketOwnerRead = "bucket-owner-read"
        case bucketOwnerFullControl = "bucket-owner-full-control"
    }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values {
    public enum ServerSideEncryption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aes256 = "AES256"
        case awsFsx = "aws:fsx"
        case awsBackup = "aws:backup"
        case awsKms = "aws:kms"
        case awsKmsDsse = "aws:kms:dsse"
    }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values {
    public enum StorageClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard = "STANDARD"
        case reducedRedundancy = "REDUCED_REDUNDANCY"
        case standardIa = "STANDARD_IA"
        case onezoneIa = "ONEZONE_IA"
        case intelligentTiering = "INTELLIGENT_TIERING"
        case glacier = "GLACIER"
        case deepArchive = "DEEP_ARCHIVE"
        case outposts = "OUTPOSTS"
        case glacierIr = "GLACIER_IR"
        case snow = "SNOW"
        case expressOnezone = "EXPRESS_ONEZONE"
        case fsxOpenzfs = "FSX_OPENZFS"
        case fsxOntap = "FSX_ONTAP"
        case awsBackupWarm = "AWS_BACKUP_WARM"
        case awsBackupLowCostWarm = "AWS_BACKUP_LOW_COST_WARM"
    }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values {
    public enum ObjectLockMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case governance = "GOVERNANCE"
        case compliance = "COMPLIANCE"
    }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values {
    public enum ObjectLockLegalHoldStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on = "ON"
        case off = "OFF"
    }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values {
    public enum ObjectLockEventHold: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on = "ON"
        case off = "OFF"
    }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "acl": acl as Any,
                "cacheControl": cacheControl as Any,
                "contentDisposition": contentDisposition as Any,
                "contentEncoding": contentEncoding as Any,
                "contentLanguage": contentLanguage as Any,
                "contentLength": contentLength as Any,
                "contentMd5": contentMd5 as Any,
                "checksumAlgorithm": checksumAlgorithm as Any,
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
                "expires": expires as Any,
                "ifMatch": ifMatch as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "grantFullControl": grantFullControl as Any,
                "grantRead": grantRead as Any,
                "grantReadAcp": grantReadAcp as Any,
                "grantWriteAcp": grantWriteAcp as Any,
                "writeOffsetBytes": writeOffsetBytes as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "storageClass": storageClass as Any,
                "websiteRedirectLocation": websiteRedirectLocation as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestPayer": requestPayer as Any,
                "tagging": tagging as Any,
                "objectLockMode": objectLockMode as Any,
                "objectLockRetainUntilDate": objectLockRetainUntilDate as Any,
                "objectLockLegalHoldStatus": objectLockLegalHoldStatus as Any,
                "objectLockEventHold": objectLockEventHold as Any,
                "objectLockEventHoldDurationDays": objectLockEventHoldDurationDays as Any,
                "objectLockEventHoldDurationYears": objectLockEventHoldDurationYears as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders {
    public static var names: [String] {
        [
            "x-amz-acl",
            "Cache-Control",
            "Content-Disposition",
            "Content-Encoding",
            "Content-Language",
            "Content-Length",
            "Content-MD5",
            "x-amz-sdk-checksum-algorithm",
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
            "Expires",
            "If-Match",
            "If-None-Match",
            "x-amz-grant-full-control",
            "x-amz-grant-read",
            "x-amz-grant-read-acp",
            "x-amz-grant-write-acp",
            "x-amz-write-offset-bytes",
            "x-amz-server-side-encryption",
            "x-amz-storage-class",
            "x-amz-website-redirect-location",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-server-side-encryption-context",
            "x-amz-server-side-encryption-bucket-key-enabled",
            "x-amz-request-payer",
            "x-amz-tagging",
            "x-amz-object-lock-mode",
            "x-amz-object-lock-retain-until-date",
            "x-amz-object-lock-legal-hold",
            "x-amz-object-lock-event-hold",
            "x-amz-object-lock-event-hold-duration-days",
            "x-amz-object-lock-event-hold-duration-years",
            "x-amz-expected-bucket-owner",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-amz-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            acl: values.acl,
            cacheControl: values.cacheControl,
            contentDisposition: values.contentDisposition,
            contentEncoding: values.contentEncoding,
            contentLanguage: values.contentLanguage,
            contentLength: values.contentLength,
            contentMd5: values.contentMd5,
            checksumAlgorithm: values.checksumAlgorithm,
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
            expires: values.expires,
            ifMatch: values.ifMatch,
            ifNoneMatch: values.ifNoneMatch,
            grantFullControl: values.grantFullControl,
            grantRead: values.grantRead,
            grantReadAcp: values.grantReadAcp,
            grantWriteAcp: values.grantWriteAcp,
            writeOffsetBytes: values.writeOffsetBytes,
            serverSideEncryption: values.serverSideEncryption,
            storageClass: values.storageClass,
            websiteRedirectLocation: values.websiteRedirectLocation,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKey: values.sseCustomerKey,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            sseKmsKeyId: values.sseKmsKeyId,
            sseKmsEncryptionContext: values.sseKmsEncryptionContext,
            bucketKeyEnabled: values.bucketKeyEnabled,
            requestPayer: values.requestPayer,
            tagging: values.tagging,
            objectLockMode: values.objectLockMode,
            objectLockRetainUntilDate: values.objectLockRetainUntilDate,
            objectLockLegalHoldStatus: values.objectLockLegalHoldStatus,
            objectLockEventHold: values.objectLockEventHold,
            objectLockEventHoldDurationDays: values.objectLockEventHoldDurationDays,
            objectLockEventHoldDurationYears: values.objectLockEventHoldDurationYears,
            expectedBucketOwner: values.expectedBucketOwner,
            metadata: prefixed["x-amz-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            acl: acl,
            cacheControl: cacheControl,
            contentDisposition: contentDisposition,
            contentEncoding: contentEncoding,
            contentLanguage: contentLanguage,
            contentLength: contentLength,
            contentMd5: contentMd5,
            checksumAlgorithm: checksumAlgorithm,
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
            expires: expires,
            ifMatch: ifMatch,
            ifNoneMatch: ifNoneMatch,
            grantFullControl: grantFullControl,
            grantRead: grantRead,
            grantReadAcp: grantReadAcp,
            grantWriteAcp: grantWriteAcp,
            writeOffsetBytes: writeOffsetBytes,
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
            expectedBucketOwner: expectedBucketOwner
        )
    }

    public var prefixed: [String: [String: String]] { ["x-amz-meta-": metadata] }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-acl")
        public var acl: AmazonS3Contracts1.Request.PutObjectHeaders.Values.Acl?
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Content-Encoding")
        public var contentEncoding: String?
        @Named("Content-Language")
        public var contentLanguage: String?
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ChecksumAlgorithm?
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
        @Named("Expires")
        public var expires: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("x-amz-grant-full-control")
        public var grantFullControl: String?
        @Named("x-amz-grant-read")
        public var grantRead: String?
        @Named("x-amz-grant-read-acp")
        public var grantReadAcp: String?
        @Named("x-amz-grant-write-acp")
        public var grantWriteAcp: String?
        @Named("x-amz-write-offset-bytes")
        public var writeOffsetBytes: Int64?
        @Named("x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ServerSideEncryption?
        @Named("x-amz-storage-class")
        public var storageClass: AmazonS3Contracts1.Request.PutObjectHeaders.Values.StorageClass?
        @Named("x-amz-website-redirect-location")
        public var websiteRedirectLocation: String?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key")
        public var sseCustomerKey: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-server-side-encryption-context")
        public var sseKmsEncryptionContext: String?
        @Named("x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-tagging")
        public var tagging: String?
        @Named("x-amz-object-lock-mode")
        public var objectLockMode: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockMode?
        @Named("x-amz-object-lock-retain-until-date")
        public var objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("x-amz-object-lock-legal-hold")
        public var objectLockLegalHoldStatus: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockLegalHoldStatus?
        @Named("x-amz-object-lock-event-hold")
        public var objectLockEventHold: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockEventHold?
        @Named("x-amz-object-lock-event-hold-duration-days")
        public var objectLockEventHoldDurationDays: Int32?
        @Named("x-amz-object-lock-event-hold-duration-years")
        public var objectLockEventHoldDurationYears: Int32?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            acl: AmazonS3Contracts1.Request.PutObjectHeaders.Values.Acl? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentLength: Int64? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ChecksumAlgorithm? = nil,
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
            expires: String? = nil,
            ifMatch: String? = nil,
            ifNoneMatch: String? = nil,
            grantFullControl: String? = nil,
            grantRead: String? = nil,
            grantReadAcp: String? = nil,
            grantWriteAcp: String? = nil,
            writeOffsetBytes: Int64? = nil,
            serverSideEncryption: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ServerSideEncryption? = nil,
            storageClass: AmazonS3Contracts1.Request.PutObjectHeaders.Values.StorageClass? = nil,
            websiteRedirectLocation: String? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKey: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            sseKmsKeyId: String? = nil,
            sseKmsEncryptionContext: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            requestPayer: String? = nil,
            tagging: String? = nil,
            objectLockMode: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockMode? = nil,
            objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            objectLockLegalHoldStatus: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockLegalHoldStatus? = nil,
            objectLockEventHold: AmazonS3Contracts1.Request.PutObjectHeaders.Values.ObjectLockEventHold? = nil,
            objectLockEventHoldDurationDays: Int32? = nil,
            objectLockEventHoldDurationYears: Int32? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.acl = acl
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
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
            self.expires = expires
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
            self.grantFullControl = grantFullControl
            self.grantRead = grantRead
            self.grantReadAcp = grantReadAcp
            self.grantWriteAcp = grantWriteAcp
            self.writeOffsetBytes = writeOffsetBytes
            self.serverSideEncryption = serverSideEncryption
            self.storageClass = storageClass
            self.websiteRedirectLocation = websiteRedirectLocation
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.sseKmsKeyId = sseKmsKeyId
            self.sseKmsEncryptionContext = sseKmsEncryptionContext
            self.bucketKeyEnabled = bucketKeyEnabled
            self.requestPayer = requestPayer
            self.tagging = tagging
            self.objectLockMode = objectLockMode
            self.objectLockRetainUntilDate = objectLockRetainUntilDate
            self.objectLockLegalHoldStatus = objectLockLegalHoldStatus
            self.objectLockEventHold = objectLockEventHold
            self.objectLockEventHoldDurationDays = objectLockEventHoldDurationDays
            self.objectLockEventHoldDurationYears = objectLockEventHoldDurationYears
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.PutObjectHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "acl": acl as Any,
                "cacheControl": cacheControl as Any,
                "contentDisposition": contentDisposition as Any,
                "contentEncoding": contentEncoding as Any,
                "contentLanguage": contentLanguage as Any,
                "contentLength": contentLength as Any,
                "contentMd5": contentMd5 as Any,
                "checksumAlgorithm": checksumAlgorithm as Any,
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
                "expires": expires as Any,
                "ifMatch": ifMatch as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "grantFullControl": grantFullControl as Any,
                "grantRead": grantRead as Any,
                "grantReadAcp": grantReadAcp as Any,
                "grantWriteAcp": grantWriteAcp as Any,
                "writeOffsetBytes": writeOffsetBytes as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "storageClass": storageClass as Any,
                "websiteRedirectLocation": websiteRedirectLocation as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseKmsEncryptionContext": sseKmsEncryptionContext.map { _ in "hidden" } as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "requestPayer": requestPayer as Any,
                "tagging": tagging as Any,
                "objectLockMode": objectLockMode as Any,
                "objectLockRetainUntilDate": objectLockRetainUntilDate as Any,
                "objectLockLegalHoldStatus": objectLockLegalHoldStatus as Any,
                "objectLockEventHold": objectLockEventHold as Any,
                "objectLockEventHoldDurationDays": objectLockEventHoldDurationDays as Any,
                "objectLockEventHoldDurationYears": objectLockEventHoldDurationYears as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.RenameObjectHeaders {
    public static var names: [String] {
        [
            "x-amz-rename-source",
            "If-Match",
            "If-None-Match",
            "If-Modified-Since",
            "If-Unmodified-Since",
            "x-amz-rename-source-if-match",
            "x-amz-rename-source-if-none-match",
            "x-amz-rename-source-if-modified-since",
            "x-amz-rename-source-if-unmodified-since",
            "x-amz-client-token",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            renameSource: values.renameSource,
            ifMatch: values.ifMatch,
            ifNoneMatch: values.ifNoneMatch,
            ifModifiedSince: values.ifModifiedSince,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            sourceIfMatch: values.sourceIfMatch,
            sourceIfNoneMatch: values.sourceIfNoneMatch,
            sourceIfModifiedSince: values.sourceIfModifiedSince,
            sourceIfUnmodifiedSince: values.sourceIfUnmodifiedSince,
            clientToken: values.clientToken
        )
    }

    public var values: Values {
        .init(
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
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.RenameObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-rename-source")
        public var renameSource: String
        @Named("If-Match")
        public var ifMatch: String?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: String?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: String?
        @Named("x-amz-rename-source-if-match")
        public var sourceIfMatch: String?
        @Named("x-amz-rename-source-if-none-match")
        public var sourceIfNoneMatch: String?
        @Named("x-amz-rename-source-if-modified-since")
        public var sourceIfModifiedSince: String?
        @Named("x-amz-rename-source-if-unmodified-since")
        public var sourceIfUnmodifiedSince: String?
        @Named("x-amz-client-token")
        public var clientToken: String?

        public init(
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
        ) {
            self.renameSource = renameSource
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
            self.ifModifiedSince = ifModifiedSince
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.sourceIfMatch = sourceIfMatch
            self.sourceIfNoneMatch = sourceIfNoneMatch
            self.sourceIfModifiedSince = sourceIfModifiedSince
            self.sourceIfUnmodifiedSince = sourceIfUnmodifiedSince
            self.clientToken = clientToken
        }
    }
}

extension AmazonS3Contracts1.Request.RestoreObjectHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.RestoreObjectHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.RestoreObjectHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(requestPayer: requestPayer, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.RestoreObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.RestoreObjectHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(requestPayer: String? = nil, checksumAlgorithm: AmazonS3Contracts1.Request.RestoreObjectHeaders.Values.ChecksumAlgorithm? = nil, expectedBucketOwner: String? = nil) {
            self.requestPayer = requestPayer
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.SelectObjectContentHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.SelectObjectContentHeaders {
    public static var names: [String] {
        ["x-amz-server-side-encryption-customer-algorithm", "x-amz-server-side-encryption-customer-key", "x-amz-server-side-encryption-customer-key-MD5", "x-amz-expected-bucket-owner"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKey: values.sseCustomerKey,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            expectedBucketOwner: values.expectedBucketOwner
        )
    }

    public var values: Values { .init(sseCustomerAlgorithm: sseCustomerAlgorithm, sseCustomerKey: sseCustomerKey, sseCustomerKeyMd5: sseCustomerKeyMd5, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.SelectObjectContentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key")
        public var sseCustomerKey: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(sseCustomerAlgorithm: String? = nil, sseCustomerKey: String? = nil, sseCustomerKeyMd5: String? = nil, expectedBucketOwner: String? = nil) {
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.SelectObjectContentHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.SelectObjectContent.ExpressionType {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.SelectObjectContent {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    expression: try XML.Member("Expression", String.markup).required(in: xml),
                    expressionType: try XML.Member("ExpressionType", AmazonS3Contracts1.Request.SelectObjectContent.ExpressionType.markup).required(in: xml),
                    inputSerialization: try XML.Member("InputSerialization", Amazon.S3.InputSerialization.markup).required(in: xml),
                    outputSerialization: try XML.Member("OutputSerialization", Amazon.S3.OutputSerialization.markup).required(in: xml),
                    requestProgress: try XML.Member("RequestProgress", Amazon.S3.RequestProgress.markup).optional(in: xml),
                    scanRange: try XML.Member("ScanRange", Amazon.S3.ScanRange.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Expression", String.markup).write(value.expression, into: &xml)
                try XML.Member("ExpressionType", AmazonS3Contracts1.Request.SelectObjectContent.ExpressionType.markup).write(value.expressionType, into: &xml)
                try XML.Member("RequestProgress", Amazon.S3.RequestProgress.markup).write(value.requestProgress, into: &xml)
                try XML.Member("InputSerialization", Amazon.S3.InputSerialization.markup).write(value.inputSerialization, into: &xml)
                try XML.Member("OutputSerialization", Amazon.S3.OutputSerialization.markup).write(value.outputSerialization, into: &xml)
                try XML.Member("ScanRange", Amazon.S3.ScanRange.markup).write(value.scanRange, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.SelectObjectContent {
    public enum ExpressionType: String, Hashable, Sendable, XML.Coded, CustomStringConvertible {
        case sql = "SQL"
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfiguration.ConfigurationState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    configurationState: try XML.Member("ConfigurationState", AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfiguration.ConfigurationState.markup).required(in: xml),
                    encryptionConfiguration: try XML.Member("EncryptionConfiguration", Amazon.S3.MetadataTableEncryptionConfiguration.markup).optional(in: xml),
                    role: try XML.Member("Role", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ConfigurationState", AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfiguration.ConfigurationState.markup).write(value.configurationState, into: &xml)
                try XML.Member("EncryptionConfiguration", Amazon.S3.MetadataTableEncryptionConfiguration.markup).write(value.encryptionConfiguration, into: &xml)
                try XML.Member("Role", String.markup).write(value.role, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataAnnotationTableConfiguration {
    public enum ConfigurationState: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfiguration.ConfigurationState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    configurationState: try XML.Member("ConfigurationState", AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfiguration.ConfigurationState.markup).required(in: xml),
                    encryptionConfiguration: try XML.Member("EncryptionConfiguration", Amazon.S3.MetadataTableEncryptionConfiguration.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ConfigurationState", AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfiguration.ConfigurationState.markup).write(value.configurationState, into: &xml)
                try XML.Member("EncryptionConfiguration", Amazon.S3.MetadataTableEncryptionConfiguration.markup).write(value.encryptionConfiguration, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataInventoryTableConfiguration {
    public enum ConfigurationState: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders {
    public static var names: [String] { ["Content-MD5", "x-amz-sdk-checksum-algorithm", "x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm, expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm, expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders.Values.ChecksumAlgorithm?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfigurationHeaders.Values.ChecksumAlgorithm? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.UpdateBucketMetadataJournalTableConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    recordExpiration: try XML.Member("RecordExpiration", Amazon.S3.RecordExpiration.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("RecordExpiration", Amazon.S3.RecordExpiration.markup).write(value.recordExpiration, into: &xml)
            }
        )
    }
}

extension AmazonS3Contracts1.Request.UpdateObjectEncryptionHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.UpdateObjectEncryptionHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.UpdateObjectEncryptionHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-expected-bucket-owner", "Content-MD5", "x-amz-sdk-checksum-algorithm"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, expectedBucketOwner: values.expectedBucketOwner, contentMd5: values.contentMd5, checksumAlgorithm: values.checksumAlgorithm)
    }

    public var values: Values { .init(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, contentMd5: contentMd5, checksumAlgorithm: checksumAlgorithm) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.UpdateObjectEncryptionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.UpdateObjectEncryptionHeaders.Values.ChecksumAlgorithm?

        public init(
            requestPayer: String? = nil,
            expectedBucketOwner: String? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.UpdateObjectEncryptionHeaders.Values.ChecksumAlgorithm? = nil
        ) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
        }
    }
}

extension AmazonS3Contracts1.Request.UploadPartHeaders.Values.ChecksumAlgorithm {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.UploadPartHeaders.Values {
    public enum ChecksumAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case crc32 = "CRC32"
        case crc32c = "CRC32C"
        case sha1 = "SHA1"
        case sha256 = "SHA256"
        case crc64nvme = "CRC64NVME"
        case sha512 = "SHA512"
        case md5 = "MD5"
        case xxhash64 = "XXHASH64"
        case xxhash3 = "XXHASH3"
        case xxhash128 = "XXHASH128"
    }
}

extension AmazonS3Contracts1.Request.UploadPartHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "contentLength": contentLength as Any,
                "contentMd5": contentMd5 as Any,
                "checksumAlgorithm": checksumAlgorithm as Any,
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
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.UploadPartHeaders {
    public static var names: [String] {
        [
            "Content-Length",
            "Content-MD5",
            "x-amz-sdk-checksum-algorithm",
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
            "x-amz-server-side-encryption-customer-key",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-request-payer",
            "x-amz-expected-bucket-owner",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            contentLength: values.contentLength,
            contentMd5: values.contentMd5,
            checksumAlgorithm: values.checksumAlgorithm,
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
            sseCustomerKey: values.sseCustomerKey,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            requestPayer: values.requestPayer,
            expectedBucketOwner: values.expectedBucketOwner
        )
    }

    public var values: Values {
        .init(
            contentLength: contentLength,
            contentMd5: contentMd5,
            checksumAlgorithm: checksumAlgorithm,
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
            sseCustomerKey: sseCustomerKey,
            sseCustomerKeyMd5: sseCustomerKeyMd5,
            requestPayer: requestPayer,
            expectedBucketOwner: expectedBucketOwner
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.UploadPartHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("Content-MD5")
        public var contentMd5: String?
        @Named("x-amz-sdk-checksum-algorithm")
        public var checksumAlgorithm: AmazonS3Contracts1.Request.UploadPartHeaders.Values.ChecksumAlgorithm?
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
        @Named("x-amz-server-side-encryption-customer-key")
        public var sseCustomerKey: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(
            contentLength: Int64? = nil,
            contentMd5: String? = nil,
            checksumAlgorithm: AmazonS3Contracts1.Request.UploadPartHeaders.Values.ChecksumAlgorithm? = nil,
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
            sseCustomerKey: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            requestPayer: String? = nil,
            expectedBucketOwner: String? = nil
        ) {
            self.contentLength = contentLength
            self.contentMd5 = contentMd5
            self.checksumAlgorithm = checksumAlgorithm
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
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.UploadPartHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "contentLength": contentLength as Any,
                "contentMd5": contentMd5 as Any,
                "checksumAlgorithm": checksumAlgorithm as Any,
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
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.UploadPartCopyHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "copySourceIfMatch": copySourceIfMatch as Any,
                "copySourceIfModifiedSince": copySourceIfModifiedSince as Any,
                "copySourceIfNoneMatch": copySourceIfNoneMatch as Any,
                "copySourceIfUnmodifiedSince": copySourceIfUnmodifiedSince as Any,
                "copySourceRange": copySourceRange as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "copySourceSseCustomerAlgorithm": copySourceSseCustomerAlgorithm as Any,
                "copySourceSseCustomerKey": copySourceSseCustomerKey.map { _ in "hidden" } as Any,
                "copySourceSseCustomerKeyMd5": copySourceSseCustomerKeyMd5 as Any,
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "expectedSourceBucketOwner": expectedSourceBucketOwner as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.UploadPartCopyHeaders {
    public static var names: [String] {
        [
            "x-amz-copy-source",
            "x-amz-copy-source-if-match",
            "x-amz-copy-source-if-modified-since",
            "x-amz-copy-source-if-none-match",
            "x-amz-copy-source-if-unmodified-since",
            "x-amz-copy-source-range",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-copy-source-server-side-encryption-customer-algorithm",
            "x-amz-copy-source-server-side-encryption-customer-key",
            "x-amz-copy-source-server-side-encryption-customer-key-MD5",
            "x-amz-request-payer",
            "x-amz-expected-bucket-owner",
            "x-amz-source-expected-bucket-owner",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            copySource: values.copySource,
            copySourceIfMatch: values.copySourceIfMatch,
            copySourceIfModifiedSince: values.copySourceIfModifiedSince,
            copySourceIfNoneMatch: values.copySourceIfNoneMatch,
            copySourceIfUnmodifiedSince: values.copySourceIfUnmodifiedSince,
            copySourceRange: values.copySourceRange,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKey: values.sseCustomerKey,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            copySourceSseCustomerAlgorithm: values.copySourceSseCustomerAlgorithm,
            copySourceSseCustomerKey: values.copySourceSseCustomerKey,
            copySourceSseCustomerKeyMd5: values.copySourceSseCustomerKeyMd5,
            requestPayer: values.requestPayer,
            expectedBucketOwner: values.expectedBucketOwner,
            expectedSourceBucketOwner: values.expectedSourceBucketOwner
        )
    }

    public var values: Values {
        .init(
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
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.UploadPartCopyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-copy-source")
        public var copySource: String
        @Named("x-amz-copy-source-if-match")
        public var copySourceIfMatch: String?
        @Named("x-amz-copy-source-if-modified-since")
        public var copySourceIfModifiedSince: String?
        @Named("x-amz-copy-source-if-none-match")
        public var copySourceIfNoneMatch: String?
        @Named("x-amz-copy-source-if-unmodified-since")
        public var copySourceIfUnmodifiedSince: String?
        @Named("x-amz-copy-source-range")
        public var copySourceRange: String?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key")
        public var sseCustomerKey: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-copy-source-server-side-encryption-customer-algorithm")
        public var copySourceSseCustomerAlgorithm: String?
        @Named("x-amz-copy-source-server-side-encryption-customer-key")
        public var copySourceSseCustomerKey: String?
        @Named("x-amz-copy-source-server-side-encryption-customer-key-MD5")
        public var copySourceSseCustomerKeyMd5: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-source-expected-bucket-owner")
        public var expectedSourceBucketOwner: String?

        public init(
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
        ) {
            self.copySource = copySource
            self.copySourceIfMatch = copySourceIfMatch
            self.copySourceIfModifiedSince = copySourceIfModifiedSince
            self.copySourceIfNoneMatch = copySourceIfNoneMatch
            self.copySourceIfUnmodifiedSince = copySourceIfUnmodifiedSince
            self.copySourceRange = copySourceRange
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.copySourceSseCustomerAlgorithm = copySourceSseCustomerAlgorithm
            self.copySourceSseCustomerKey = copySourceSseCustomerKey
            self.copySourceSseCustomerKeyMd5 = copySourceSseCustomerKeyMd5
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.expectedSourceBucketOwner = expectedSourceBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.UploadPartCopyHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "copySource": copySource as Any,
                "copySourceIfMatch": copySourceIfMatch as Any,
                "copySourceIfModifiedSince": copySourceIfModifiedSince as Any,
                "copySourceIfNoneMatch": copySourceIfNoneMatch as Any,
                "copySourceIfUnmodifiedSince": copySourceIfUnmodifiedSince as Any,
                "copySourceRange": copySourceRange as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "copySourceSseCustomerAlgorithm": copySourceSseCustomerAlgorithm as Any,
                "copySourceSseCustomerKey": copySourceSseCustomerKey.map { _ in "hidden" } as Any,
                "copySourceSseCustomerKeyMd5": copySourceSseCustomerKeyMd5 as Any,
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "expectedSourceBucketOwner": expectedSourceBucketOwner as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders.Values.ChecksumType {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders.Values {
    public enum ChecksumType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case composite = "COMPOSITE"
        case fullObject = "FULL_OBJECT"
    }
}

extension AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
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
                "mpuObjectSize": mpuObjectSize as Any,
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "ifMatch": ifMatch as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders {
    public static var names: [String] {
        [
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
            "x-amz-mp-object-size",
            "x-amz-request-payer",
            "x-amz-expected-bucket-owner",
            "If-Match",
            "If-None-Match",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key",
            "x-amz-server-side-encryption-customer-key-MD5",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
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
            mpuObjectSize: values.mpuObjectSize,
            requestPayer: values.requestPayer,
            expectedBucketOwner: values.expectedBucketOwner,
            ifMatch: values.ifMatch,
            ifNoneMatch: values.ifNoneMatch,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKey: values.sseCustomerKey,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5
        )
    }

    public var values: Values {
        .init(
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
            mpuObjectSize: mpuObjectSize,
            requestPayer: requestPayer,
            expectedBucketOwner: expectedBucketOwner,
            ifMatch: ifMatch,
            ifNoneMatch: ifNoneMatch,
            sseCustomerAlgorithm: sseCustomerAlgorithm,
            sseCustomerKey: sseCustomerKey,
            sseCustomerKeyMd5: sseCustomerKeyMd5
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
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
        public var checksumType: AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders.Values.ChecksumType?
        @Named("x-amz-mp-object-size")
        public var mpuObjectSize: Int64?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("If-Match")
        public var ifMatch: String?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key")
        public var sseCustomerKey: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?

        public init(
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
            checksumType: AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders.Values.ChecksumType? = nil,
            mpuObjectSize: Int64? = nil,
            requestPayer: String? = nil,
            expectedBucketOwner: String? = nil,
            ifMatch: String? = nil,
            ifNoneMatch: String? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseCustomerKey: String? = nil,
            sseCustomerKeyMd5: String? = nil
        ) {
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
            self.mpuObjectSize = mpuObjectSize
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
        }
    }
}

extension AmazonS3Contracts1.Request.CompleteMultipartUploadHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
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
                "mpuObjectSize": mpuObjectSize as Any,
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "ifMatch": ifMatch as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.HeadObjectHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "ifMatch": ifMatch as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "range": range as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "checksumMode": checksumMode as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.HeadObjectHeaders {
    public static var names: [String] {
        [
            "If-Match",
            "If-Modified-Since",
            "If-None-Match",
            "If-Unmodified-Since",
            "Range",
            "x-amz-server-side-encryption-customer-algorithm",
            "x-amz-server-side-encryption-customer-key",
            "x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-request-payer",
            "x-amz-expected-bucket-owner",
            "x-amz-checksum-mode",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            ifMatch: values.ifMatch,
            ifModifiedSince: values.ifModifiedSince,
            ifNoneMatch: values.ifNoneMatch,
            ifUnmodifiedSince: values.ifUnmodifiedSince,
            range: values.range,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseCustomerKey: values.sseCustomerKey,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            requestPayer: values.requestPayer,
            expectedBucketOwner: values.expectedBucketOwner,
            checksumMode: values.checksumMode
        )
    }

    public var values: Values {
        .init(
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
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.HeadObjectHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: String?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Unmodified-Since")
        public var ifUnmodifiedSince: String?
        @Named("Range")
        public var range: String?
        @Named("x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-server-side-encryption-customer-key")
        public var sseCustomerKey: String?
        @Named("x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-checksum-mode")
        public var checksumMode: String?

        public init(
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
        ) {
            self.ifMatch = ifMatch
            self.ifModifiedSince = ifModifiedSince
            self.ifNoneMatch = ifNoneMatch
            self.ifUnmodifiedSince = ifUnmodifiedSince
            self.range = range
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseCustomerKey = sseCustomerKey
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.checksumMode = checksumMode
        }
    }
}

extension AmazonS3Contracts1.Request.HeadObjectHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "ifMatch": ifMatch as Any,
                "ifModifiedSince": ifModifiedSince as Any,
                "ifNoneMatch": ifNoneMatch as Any,
                "ifUnmodifiedSince": ifUnmodifiedSince as Any,
                "range": range as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseCustomerKey": sseCustomerKey.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "requestPayer": requestPayer as Any,
                "expectedBucketOwner": expectedBucketOwner as Any,
                "checksumMode": checksumMode as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.Request.ListObjectsHeaders {
    public static var names: [String] { ["x-amz-request-payer", "x-amz-expected-bucket-owner", "x-amz-optional-object-attributes"] }
    public static var lists: [String] { ["x-amz-optional-object-attributes"] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestPayer: values.requestPayer, expectedBucketOwner: values.expectedBucketOwner, optionalObjectAttributes: values.optionalObjectAttributes)
    }

    public var values: Values { .init(requestPayer: requestPayer, expectedBucketOwner: expectedBucketOwner, optionalObjectAttributes: optionalObjectAttributes) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.ListObjectsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-payer")
        public var requestPayer: String?
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?
        @Named("x-amz-optional-object-attributes")
        public var optionalObjectAttributes: [String]?

        public init(requestPayer: String? = nil, expectedBucketOwner: String? = nil, optionalObjectAttributes: [String]? = nil) {
            self.requestPayer = requestPayer
            self.expectedBucketOwner = expectedBucketOwner
            self.optionalObjectAttributes = optionalObjectAttributes
        }
    }
}

extension AmazonS3Contracts1.Request.CreateBucketHeaders.Values.Acl {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateBucketHeaders.Values.ObjectOwnership {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateBucketHeaders.Values.BucketNamespace {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.Request.CreateBucketHeaders.Values {
    public enum Acl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `private`
        case publicRead = "public-read"
        case publicReadWrite = "public-read-write"
        case authenticatedRead = "authenticated-read"
    }
}

extension AmazonS3Contracts1.Request.CreateBucketHeaders.Values {
    public enum ObjectOwnership: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bucketOwnerPreferred = "BucketOwnerPreferred"
        case objectWriter = "ObjectWriter"
        case bucketOwnerEnforced = "BucketOwnerEnforced"
    }
}

extension AmazonS3Contracts1.Request.CreateBucketHeaders.Values {
    public enum BucketNamespace: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accountRegional = "account-regional"
        case global
    }
}

extension AmazonS3Contracts1.Request.CreateBucketHeaders {
    public static var names: [String] {
        [
            "x-amz-acl",
            "x-amz-grant-full-control",
            "x-amz-grant-read",
            "x-amz-grant-read-acp",
            "x-amz-grant-write",
            "x-amz-grant-write-acp",
            "x-amz-bucket-object-lock-enabled",
            "x-amz-object-ownership",
            "x-amz-bucket-namespace",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            acl: values.acl,
            grantFullControl: values.grantFullControl,
            grantRead: values.grantRead,
            grantReadAcp: values.grantReadAcp,
            grantWrite: values.grantWrite,
            grantWriteAcp: values.grantWriteAcp,
            objectLockEnabledForBucket: values.objectLockEnabledForBucket,
            objectOwnership: values.objectOwnership,
            bucketNamespace: values.bucketNamespace
        )
    }

    public var values: Values {
        .init(
            acl: acl,
            grantFullControl: grantFullControl,
            grantRead: grantRead,
            grantReadAcp: grantReadAcp,
            grantWrite: grantWrite,
            grantWriteAcp: grantWriteAcp,
            objectLockEnabledForBucket: objectLockEnabledForBucket,
            objectOwnership: objectOwnership,
            bucketNamespace: bucketNamespace
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.CreateBucketHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-acl")
        public var acl: AmazonS3Contracts1.Request.CreateBucketHeaders.Values.Acl?
        @Named("x-amz-grant-full-control")
        public var grantFullControl: String?
        @Named("x-amz-grant-read")
        public var grantRead: String?
        @Named("x-amz-grant-read-acp")
        public var grantReadAcp: String?
        @Named("x-amz-grant-write")
        public var grantWrite: String?
        @Named("x-amz-grant-write-acp")
        public var grantWriteAcp: String?
        @Named("x-amz-bucket-object-lock-enabled")
        public var objectLockEnabledForBucket: Bool?
        @Named("x-amz-object-ownership")
        public var objectOwnership: AmazonS3Contracts1.Request.CreateBucketHeaders.Values.ObjectOwnership?
        @Named("x-amz-bucket-namespace")
        public var bucketNamespace: AmazonS3Contracts1.Request.CreateBucketHeaders.Values.BucketNamespace?

        public init(
            acl: AmazonS3Contracts1.Request.CreateBucketHeaders.Values.Acl? = nil,
            grantFullControl: String? = nil,
            grantRead: String? = nil,
            grantReadAcp: String? = nil,
            grantWrite: String? = nil,
            grantWriteAcp: String? = nil,
            objectLockEnabledForBucket: Bool? = nil,
            objectOwnership: AmazonS3Contracts1.Request.CreateBucketHeaders.Values.ObjectOwnership? = nil,
            bucketNamespace: AmazonS3Contracts1.Request.CreateBucketHeaders.Values.BucketNamespace? = nil
        ) {
            self.acl = acl
            self.grantFullControl = grantFullControl
            self.grantRead = grantRead
            self.grantReadAcp = grantReadAcp
            self.grantWrite = grantWrite
            self.grantWriteAcp = grantWriteAcp
            self.objectLockEnabledForBucket = objectLockEnabledForBucket
            self.objectOwnership = objectOwnership
            self.bucketNamespace = bucketNamespace
        }
    }
}

extension AmazonS3Contracts1.Request.DeleteBucketHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.DeleteBucketHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}

extension AmazonS3Contracts1.Request.HeadBucketHeaders {
    public static var names: [String] { ["x-amz-expected-bucket-owner"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(expectedBucketOwner: values.expectedBucketOwner)
    }

    public var values: Values { .init(expectedBucketOwner: expectedBucketOwner) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonS3Contracts1.Request.HeadBucketHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-expected-bucket-owner")
        public var expectedBucketOwner: String?

        public init(expectedBucketOwner: String? = nil) {
            self.expectedBucketOwner = expectedBucketOwner
        }
    }
}
