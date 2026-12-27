public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Amazon.S3 {
    public struct MultipartUpload: Hashable, Sendable, XML.Coded {
        public var uploadId: String?
        public var key: String?
        public var initiated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var storageClass: Amazon.S3.MultipartUpload.StorageClass?
        public var owner: Amazon.S3.Owner?
        public var initiator: Amazon.S3.Initiator?
        public var checksumAlgorithm: Amazon.S3.MultipartUpload.ChecksumAlgorithm?
        public var checksumType: Amazon.S3.MultipartUpload.ChecksumType?
        public var versionId: String?

        public init(
            uploadId: String? = nil,
            key: String? = nil,
            initiated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            storageClass: Amazon.S3.MultipartUpload.StorageClass? = nil,
            owner: Amazon.S3.Owner? = nil,
            initiator: Amazon.S3.Initiator? = nil,
            checksumAlgorithm: Amazon.S3.MultipartUpload.ChecksumAlgorithm? = nil,
            checksumType: Amazon.S3.MultipartUpload.ChecksumType? = nil,
            versionId: String? = nil
        ) {
            self.uploadId = uploadId
            self.key = key
            self.initiated = initiated
            self.storageClass = storageClass
            self.owner = owner
            self.initiator = initiator
            self.checksumAlgorithm = checksumAlgorithm
            self.checksumType = checksumType
            self.versionId = versionId
        }
    }
}

extension Amazon.S3.MultipartUpload.StorageClass {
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

extension Amazon.S3.MultipartUpload.ChecksumAlgorithm {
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

extension Amazon.S3.MultipartUpload.ChecksumType {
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

extension Amazon.S3.MultipartUpload {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    uploadId: try XML.Member("UploadId", String.markup).optional(in: xml),
                    key: try XML.Member("Key", String.markup).optional(in: xml),
                    initiated: try XML.Member("Initiated", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml),
                    storageClass: try XML.Member("StorageClass", Amazon.S3.MultipartUpload.StorageClass.markup).optional(in: xml),
                    owner: try XML.Member("Owner", Amazon.S3.Owner.markup).optional(in: xml),
                    initiator: try XML.Member("Initiator", Amazon.S3.Initiator.markup).optional(in: xml),
                    checksumAlgorithm: try XML.Member("ChecksumAlgorithm", Amazon.S3.MultipartUpload.ChecksumAlgorithm.markup).optional(in: xml),
                    checksumType: try XML.Member("ChecksumType", Amazon.S3.MultipartUpload.ChecksumType.markup).optional(in: xml),
                    versionId: try XML.Member("VersionId", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("UploadId", String.markup).write(value.uploadId, into: &xml)
                try XML.Member("Key", String.markup).write(value.key, into: &xml)
                try XML.Member("Initiated", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.initiated, into: &xml)
                try XML.Member("StorageClass", Amazon.S3.MultipartUpload.StorageClass.markup).write(value.storageClass, into: &xml)
                try XML.Member("Owner", Amazon.S3.Owner.markup).write(value.owner, into: &xml)
                try XML.Member("Initiator", Amazon.S3.Initiator.markup).write(value.initiator, into: &xml)
                try XML.Member("ChecksumAlgorithm", Amazon.S3.MultipartUpload.ChecksumAlgorithm.markup).write(value.checksumAlgorithm, into: &xml)
                try XML.Member("ChecksumType", Amazon.S3.MultipartUpload.ChecksumType.markup).write(value.checksumType, into: &xml)
                try XML.Member("VersionId", String.markup).write(value.versionId, into: &xml)
            }
        )
    }
}

extension Amazon.S3.MultipartUpload {
    public enum StorageClass: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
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

extension Amazon.S3.MultipartUpload {
    public enum ChecksumAlgorithm: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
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

extension Amazon.S3.MultipartUpload {
    public enum ChecksumType: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case composite
        case fullObject
        case other(String)
    }
}
