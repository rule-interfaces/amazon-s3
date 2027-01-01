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
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface

extension AmazonS3Contracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ObjectLambda: ObjectLambda.Interface, Sendable {
        public protocol Interface {
            func writeGetObjectResponse(_ headers: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders, _ request: [Byte]) async throws(Amazon.S3.Failure)
        }
    }
}

extension AmazonS3Contracts1.ObjectLambda: HTTP.Interface {}

extension AmazonS3Contracts1.ObjectLambda.WriteGetObjectResponse: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "WriteGetObjectResponse"
        HTTP.Header.record(AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "x-amz-signing-name"), .init(unchecked: "s3-object-lambda"))
        HTTP.Target.Host("{x-amz-request-route}.s3-object-lambda.{region}.amazonaws.com", from: "s3.{region}.amazonaws.com")
    }
}

extension AmazonS3Contracts1.ObjectLambda {
    public enum Request {}
}

extension AmazonS3Contracts1.ObjectLambda.Request {
    public struct WriteGetObjectResponseHeaders: Hashable, HTTP.Header.Record {
        public var requestRoute: String
        public var requestToken: String
        public var statusCode: Int32?
        public var errorCode: String?
        public var errorMessage: String?
        public var acceptRanges: String?
        public var cacheControl: String?
        public var contentDisposition: String?
        public var contentEncoding: String?
        public var contentLanguage: String?
        public var contentLength: Int64?
        public var contentRange: String?
        public var contentType: String?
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
        public var deleteMarker: Bool?
        public var eTag: String?
        public var expires: String?
        public var expiration: String?
        public var lastModified: String?
        public var missingMeta: Int32?
        public var objectLockMode: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ObjectLockMode?
        public var objectLockLegalHoldStatus: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ObjectLockLegalHoldStatus?
        public var objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var partsCount: Int32?
        public var replicationStatus: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ReplicationStatus?
        public var requestCharged: String?
        public var restore: String?
        public var serverSideEncryption: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ServerSideEncryption?
        public var sseCustomerAlgorithm: String?
        public var sseKmsKeyId: String?
        public var sseCustomerKeyMd5: String?
        public var storageClass: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.StorageClass?
        public var tagCount: Int32?
        public var versionId: String?
        public var bucketKeyEnabled: Bool?
        public var metadata: [String: String]

        @inline(never)
        public init(
            requestRoute: String,
            requestToken: String,
            statusCode: Int32? = nil,
            errorCode: String? = nil,
            errorMessage: String? = nil,
            acceptRanges: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentLength: Int64? = nil,
            contentRange: String? = nil,
            contentType: String? = nil,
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
            deleteMarker: Bool? = nil,
            eTag: String? = nil,
            expires: String? = nil,
            expiration: String? = nil,
            lastModified: String? = nil,
            missingMeta: Int32? = nil,
            objectLockMode: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ObjectLockMode? = nil,
            objectLockLegalHoldStatus: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ObjectLockLegalHoldStatus? = nil,
            objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            partsCount: Int32? = nil,
            replicationStatus: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ReplicationStatus? = nil,
            requestCharged: String? = nil,
            restore: String? = nil,
            serverSideEncryption: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ServerSideEncryption? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseKmsKeyId: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            storageClass: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.StorageClass? = nil,
            tagCount: Int32? = nil,
            versionId: String? = nil,
            bucketKeyEnabled: Bool? = nil,
            metadata: [String: String] = [:]
        ) {
            self.requestRoute = requestRoute
            self.requestToken = requestToken
            self.statusCode = statusCode
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.acceptRanges = acceptRanges
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentLength = contentLength
            self.contentRange = contentRange
            self.contentType = contentType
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
            self.deleteMarker = deleteMarker
            self.eTag = eTag
            self.expires = expires
            self.expiration = expiration
            self.lastModified = lastModified
            self.missingMeta = missingMeta
            self.objectLockMode = objectLockMode
            self.objectLockLegalHoldStatus = objectLockLegalHoldStatus
            self.objectLockRetainUntilDate = objectLockRetainUntilDate
            self.partsCount = partsCount
            self.replicationStatus = replicationStatus
            self.requestCharged = requestCharged
            self.restore = restore
            self.serverSideEncryption = serverSideEncryption
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseKmsKeyId = sseKmsKeyId
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.storageClass = storageClass
            self.tagCount = tagCount
            self.versionId = versionId
            self.bucketKeyEnabled = bucketKeyEnabled
            self.metadata = metadata
        }
    }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ObjectLockMode {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ObjectLockLegalHoldStatus {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ReplicationStatus {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ServerSideEncryption {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.StorageClass {
    public var description: String { rawValue }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values {
    public enum ObjectLockMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case governance = "GOVERNANCE"
        case compliance = "COMPLIANCE"
    }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values {
    public enum ObjectLockLegalHoldStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on = "ON"
        case off = "OFF"
    }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values {
    public enum ReplicationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case complete = "COMPLETE"
        case pending = "PENDING"
        case failed = "FAILED"
        case replica = "REPLICA"
        case completed = "COMPLETED"
    }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values {
    public enum ServerSideEncryption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case aes256 = "AES256"
        case awsFsx = "aws:fsx"
        case awsBackup = "aws:backup"
        case awsKms = "aws:kms"
        case awsKmsDsse = "aws:kms:dsse"
    }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values {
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

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "requestRoute": requestRoute as Any,
                "requestToken": requestToken as Any,
                "statusCode": statusCode as Any,
                "errorCode": errorCode as Any,
                "errorMessage": errorMessage as Any,
                "acceptRanges": acceptRanges as Any,
                "cacheControl": cacheControl as Any,
                "contentDisposition": contentDisposition as Any,
                "contentEncoding": contentEncoding as Any,
                "contentLanguage": contentLanguage as Any,
                "contentLength": contentLength as Any,
                "contentRange": contentRange as Any,
                "contentType": contentType as Any,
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
                "deleteMarker": deleteMarker as Any,
                "eTag": eTag as Any,
                "expires": expires as Any,
                "expiration": expiration as Any,
                "lastModified": lastModified as Any,
                "missingMeta": missingMeta as Any,
                "objectLockMode": objectLockMode as Any,
                "objectLockLegalHoldStatus": objectLockLegalHoldStatus as Any,
                "objectLockRetainUntilDate": objectLockRetainUntilDate as Any,
                "partsCount": partsCount as Any,
                "replicationStatus": replicationStatus as Any,
                "requestCharged": requestCharged as Any,
                "restore": restore as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "storageClass": storageClass as Any,
                "tagCount": tagCount as Any,
                "versionId": versionId as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders {
    public static var names: [String] {
        [
            "x-amz-request-route",
            "x-amz-request-token",
            "x-amz-fwd-status",
            "x-amz-fwd-error-code",
            "x-amz-fwd-error-message",
            "x-amz-fwd-header-accept-ranges",
            "x-amz-fwd-header-Cache-Control",
            "x-amz-fwd-header-Content-Disposition",
            "x-amz-fwd-header-Content-Encoding",
            "x-amz-fwd-header-Content-Language",
            "Content-Length",
            "x-amz-fwd-header-Content-Range",
            "x-amz-fwd-header-Content-Type",
            "x-amz-fwd-header-x-amz-checksum-crc32",
            "x-amz-fwd-header-x-amz-checksum-crc32c",
            "x-amz-fwd-header-x-amz-checksum-crc64nvme",
            "x-amz-fwd-header-x-amz-checksum-sha1",
            "x-amz-fwd-header-x-amz-checksum-sha256",
            "x-amz-fwd-header-x-amz-checksum-sha512",
            "x-amz-fwd-header-x-amz-checksum-md5",
            "x-amz-fwd-header-x-amz-checksum-xxhash64",
            "x-amz-fwd-header-x-amz-checksum-xxhash3",
            "x-amz-fwd-header-x-amz-checksum-xxhash128",
            "x-amz-fwd-header-x-amz-delete-marker",
            "x-amz-fwd-header-ETag",
            "x-amz-fwd-header-Expires",
            "x-amz-fwd-header-x-amz-expiration",
            "x-amz-fwd-header-Last-Modified",
            "x-amz-fwd-header-x-amz-missing-meta",
            "x-amz-fwd-header-x-amz-object-lock-mode",
            "x-amz-fwd-header-x-amz-object-lock-legal-hold",
            "x-amz-fwd-header-x-amz-object-lock-retain-until-date",
            "x-amz-fwd-header-x-amz-mp-parts-count",
            "x-amz-fwd-header-x-amz-replication-status",
            "x-amz-fwd-header-x-amz-request-charged",
            "x-amz-fwd-header-x-amz-restore",
            "x-amz-fwd-header-x-amz-server-side-encryption",
            "x-amz-fwd-header-x-amz-server-side-encryption-customer-algorithm",
            "x-amz-fwd-header-x-amz-server-side-encryption-aws-kms-key-id",
            "x-amz-fwd-header-x-amz-server-side-encryption-customer-key-MD5",
            "x-amz-fwd-header-x-amz-storage-class",
            "x-amz-fwd-header-x-amz-tagging-count",
            "x-amz-fwd-header-x-amz-version-id",
            "x-amz-fwd-header-x-amz-server-side-encryption-bucket-key-enabled",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { ["x-amz-meta-"] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            requestRoute: values.requestRoute,
            requestToken: values.requestToken,
            statusCode: values.statusCode,
            errorCode: values.errorCode,
            errorMessage: values.errorMessage,
            acceptRanges: values.acceptRanges,
            cacheControl: values.cacheControl,
            contentDisposition: values.contentDisposition,
            contentEncoding: values.contentEncoding,
            contentLanguage: values.contentLanguage,
            contentLength: values.contentLength,
            contentRange: values.contentRange,
            contentType: values.contentType,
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
            deleteMarker: values.deleteMarker,
            eTag: values.eTag,
            expires: values.expires,
            expiration: values.expiration,
            lastModified: values.lastModified,
            missingMeta: values.missingMeta,
            objectLockMode: values.objectLockMode,
            objectLockLegalHoldStatus: values.objectLockLegalHoldStatus,
            objectLockRetainUntilDate: values.objectLockRetainUntilDate,
            partsCount: values.partsCount,
            replicationStatus: values.replicationStatus,
            requestCharged: values.requestCharged,
            restore: values.restore,
            serverSideEncryption: values.serverSideEncryption,
            sseCustomerAlgorithm: values.sseCustomerAlgorithm,
            sseKmsKeyId: values.sseKmsKeyId,
            sseCustomerKeyMd5: values.sseCustomerKeyMd5,
            storageClass: values.storageClass,
            tagCount: values.tagCount,
            versionId: values.versionId,
            bucketKeyEnabled: values.bucketKeyEnabled,
            metadata: prefixed["x-amz-meta-"] ?? [:]
        )
    }

    public var values: Values {
        .init(
            requestRoute: requestRoute,
            requestToken: requestToken,
            statusCode: statusCode,
            errorCode: errorCode,
            errorMessage: errorMessage,
            acceptRanges: acceptRanges,
            cacheControl: cacheControl,
            contentDisposition: contentDisposition,
            contentEncoding: contentEncoding,
            contentLanguage: contentLanguage,
            contentLength: contentLength,
            contentRange: contentRange,
            contentType: contentType,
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
            deleteMarker: deleteMarker,
            eTag: eTag,
            expires: expires,
            expiration: expiration,
            lastModified: lastModified,
            missingMeta: missingMeta,
            objectLockMode: objectLockMode,
            objectLockLegalHoldStatus: objectLockLegalHoldStatus,
            objectLockRetainUntilDate: objectLockRetainUntilDate,
            partsCount: partsCount,
            replicationStatus: replicationStatus,
            requestCharged: requestCharged,
            restore: restore,
            serverSideEncryption: serverSideEncryption,
            sseCustomerAlgorithm: sseCustomerAlgorithm,
            sseKmsKeyId: sseKmsKeyId,
            sseCustomerKeyMd5: sseCustomerKeyMd5,
            storageClass: storageClass,
            tagCount: tagCount,
            versionId: versionId,
            bucketKeyEnabled: bucketKeyEnabled
        )
    }

    public var prefixed: [String: [String: String]] { ["x-amz-meta-": metadata] }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amz-request-route")
        public var requestRoute: String
        @Named("x-amz-request-token")
        public var requestToken: String
        @Named("x-amz-fwd-status")
        public var statusCode: Int32?
        @Named("x-amz-fwd-error-code")
        public var errorCode: String?
        @Named("x-amz-fwd-error-message")
        public var errorMessage: String?
        @Named("x-amz-fwd-header-accept-ranges")
        public var acceptRanges: String?
        @Named("x-amz-fwd-header-Cache-Control")
        public var cacheControl: String?
        @Named("x-amz-fwd-header-Content-Disposition")
        public var contentDisposition: String?
        @Named("x-amz-fwd-header-Content-Encoding")
        public var contentEncoding: String?
        @Named("x-amz-fwd-header-Content-Language")
        public var contentLanguage: String?
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("x-amz-fwd-header-Content-Range")
        public var contentRange: String?
        @Named("x-amz-fwd-header-Content-Type")
        public var contentType: String?
        @Named("x-amz-fwd-header-x-amz-checksum-crc32")
        public var checksumCrc32: String?
        @Named("x-amz-fwd-header-x-amz-checksum-crc32c")
        public var checksumCrc32c: String?
        @Named("x-amz-fwd-header-x-amz-checksum-crc64nvme")
        public var checksumCrc64nvme: String?
        @Named("x-amz-fwd-header-x-amz-checksum-sha1")
        public var checksumSha1: String?
        @Named("x-amz-fwd-header-x-amz-checksum-sha256")
        public var checksumSha256: String?
        @Named("x-amz-fwd-header-x-amz-checksum-sha512")
        public var checksumSha512: String?
        @Named("x-amz-fwd-header-x-amz-checksum-md5")
        public var checksumMd5: String?
        @Named("x-amz-fwd-header-x-amz-checksum-xxhash64")
        public var checksumXxhash64: String?
        @Named("x-amz-fwd-header-x-amz-checksum-xxhash3")
        public var checksumXxhash3: String?
        @Named("x-amz-fwd-header-x-amz-checksum-xxhash128")
        public var checksumXxhash128: String?
        @Named("x-amz-fwd-header-x-amz-delete-marker")
        public var deleteMarker: Bool?
        @Named("x-amz-fwd-header-ETag")
        public var eTag: String?
        @Named("x-amz-fwd-header-Expires")
        public var expires: String?
        @Named("x-amz-fwd-header-x-amz-expiration")
        public var expiration: String?
        @Named("x-amz-fwd-header-Last-Modified")
        public var lastModified: String?
        @Named("x-amz-fwd-header-x-amz-missing-meta")
        public var missingMeta: Int32?
        @Named("x-amz-fwd-header-x-amz-object-lock-mode")
        public var objectLockMode: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ObjectLockMode?
        @Named("x-amz-fwd-header-x-amz-object-lock-legal-hold")
        public var objectLockLegalHoldStatus: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ObjectLockLegalHoldStatus?
        @Named("x-amz-fwd-header-x-amz-object-lock-retain-until-date")
        public var objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("x-amz-fwd-header-x-amz-mp-parts-count")
        public var partsCount: Int32?
        @Named("x-amz-fwd-header-x-amz-replication-status")
        public var replicationStatus: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ReplicationStatus?
        @Named("x-amz-fwd-header-x-amz-request-charged")
        public var requestCharged: String?
        @Named("x-amz-fwd-header-x-amz-restore")
        public var restore: String?
        @Named("x-amz-fwd-header-x-amz-server-side-encryption")
        public var serverSideEncryption: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ServerSideEncryption?
        @Named("x-amz-fwd-header-x-amz-server-side-encryption-customer-algorithm")
        public var sseCustomerAlgorithm: String?
        @Named("x-amz-fwd-header-x-amz-server-side-encryption-aws-kms-key-id")
        public var sseKmsKeyId: String?
        @Named("x-amz-fwd-header-x-amz-server-side-encryption-customer-key-MD5")
        public var sseCustomerKeyMd5: String?
        @Named("x-amz-fwd-header-x-amz-storage-class")
        public var storageClass: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.StorageClass?
        @Named("x-amz-fwd-header-x-amz-tagging-count")
        public var tagCount: Int32?
        @Named("x-amz-fwd-header-x-amz-version-id")
        public var versionId: String?
        @Named("x-amz-fwd-header-x-amz-server-side-encryption-bucket-key-enabled")
        public var bucketKeyEnabled: Bool?

        @inline(never)
        public init(
            requestRoute: String,
            requestToken: String,
            statusCode: Int32? = nil,
            errorCode: String? = nil,
            errorMessage: String? = nil,
            acceptRanges: String? = nil,
            cacheControl: String? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentLength: Int64? = nil,
            contentRange: String? = nil,
            contentType: String? = nil,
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
            deleteMarker: Bool? = nil,
            eTag: String? = nil,
            expires: String? = nil,
            expiration: String? = nil,
            lastModified: String? = nil,
            missingMeta: Int32? = nil,
            objectLockMode: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ObjectLockMode? = nil,
            objectLockLegalHoldStatus: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ObjectLockLegalHoldStatus? = nil,
            objectLockRetainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            partsCount: Int32? = nil,
            replicationStatus: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ReplicationStatus? = nil,
            requestCharged: String? = nil,
            restore: String? = nil,
            serverSideEncryption: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.ServerSideEncryption? = nil,
            sseCustomerAlgorithm: String? = nil,
            sseKmsKeyId: String? = nil,
            sseCustomerKeyMd5: String? = nil,
            storageClass: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders.Values.StorageClass? = nil,
            tagCount: Int32? = nil,
            versionId: String? = nil,
            bucketKeyEnabled: Bool? = nil
        ) {
            self.requestRoute = requestRoute
            self.requestToken = requestToken
            self.statusCode = statusCode
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.acceptRanges = acceptRanges
            self.cacheControl = cacheControl
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentLength = contentLength
            self.contentRange = contentRange
            self.contentType = contentType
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
            self.deleteMarker = deleteMarker
            self.eTag = eTag
            self.expires = expires
            self.expiration = expiration
            self.lastModified = lastModified
            self.missingMeta = missingMeta
            self.objectLockMode = objectLockMode
            self.objectLockLegalHoldStatus = objectLockLegalHoldStatus
            self.objectLockRetainUntilDate = objectLockRetainUntilDate
            self.partsCount = partsCount
            self.replicationStatus = replicationStatus
            self.requestCharged = requestCharged
            self.restore = restore
            self.serverSideEncryption = serverSideEncryption
            self.sseCustomerAlgorithm = sseCustomerAlgorithm
            self.sseKmsKeyId = sseKmsKeyId
            self.sseCustomerKeyMd5 = sseCustomerKeyMd5
            self.storageClass = storageClass
            self.tagCount = tagCount
            self.versionId = versionId
            self.bucketKeyEnabled = bucketKeyEnabled
        }
    }
}

extension AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "requestRoute": requestRoute as Any,
                "requestToken": requestToken as Any,
                "statusCode": statusCode as Any,
                "errorCode": errorCode as Any,
                "errorMessage": errorMessage as Any,
                "acceptRanges": acceptRanges as Any,
                "cacheControl": cacheControl as Any,
                "contentDisposition": contentDisposition as Any,
                "contentEncoding": contentEncoding as Any,
                "contentLanguage": contentLanguage as Any,
                "contentLength": contentLength as Any,
                "contentRange": contentRange as Any,
                "contentType": contentType as Any,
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
                "deleteMarker": deleteMarker as Any,
                "eTag": eTag as Any,
                "expires": expires as Any,
                "expiration": expiration as Any,
                "lastModified": lastModified as Any,
                "missingMeta": missingMeta as Any,
                "objectLockMode": objectLockMode as Any,
                "objectLockLegalHoldStatus": objectLockLegalHoldStatus as Any,
                "objectLockRetainUntilDate": objectLockRetainUntilDate as Any,
                "partsCount": partsCount as Any,
                "replicationStatus": replicationStatus as Any,
                "requestCharged": requestCharged as Any,
                "restore": restore as Any,
                "serverSideEncryption": serverSideEncryption as Any,
                "sseCustomerAlgorithm": sseCustomerAlgorithm as Any,
                "sseKmsKeyId": sseKmsKeyId.map { _ in "hidden" } as Any,
                "sseCustomerKeyMd5": sseCustomerKeyMd5 as Any,
                "storageClass": storageClass as Any,
                "tagCount": tagCount as Any,
                "versionId": versionId as Any,
                "bucketKeyEnabled": bucketKeyEnabled as Any,
                "metadata": metadata as Any,
            ],
            displayStyle: .struct
        )
    }
}
