public import XML

extension Amazon.S3 {
    public struct ListPartsOutput: Hashable, Sendable, XML.Coded {
        public var bucket: String?
        public var key: String?
        public var uploadId: String?
        public var partNumberMarker: String?
        public var nextPartNumberMarker: String?
        public var maxParts: Int32?
        public var isTruncated: Bool?
        public var parts: [Amazon.S3.Part]?
        public var initiator: Amazon.S3.Initiator?
        public var owner: Amazon.S3.Owner?
        public var storageClass: Amazon.S3.ListPartsOutput.StorageClass?
        public var checksumAlgorithm: Amazon.S3.ListPartsOutput.ChecksumAlgorithm?
        public var checksumType: Amazon.S3.ListPartsOutput.ChecksumType?

        public init(
            bucket: String? = nil,
            key: String? = nil,
            uploadId: String? = nil,
            partNumberMarker: String? = nil,
            nextPartNumberMarker: String? = nil,
            maxParts: Int32? = nil,
            isTruncated: Bool? = nil,
            parts: [Amazon.S3.Part]? = nil,
            initiator: Amazon.S3.Initiator? = nil,
            owner: Amazon.S3.Owner? = nil,
            storageClass: Amazon.S3.ListPartsOutput.StorageClass? = nil,
            checksumAlgorithm: Amazon.S3.ListPartsOutput.ChecksumAlgorithm? = nil,
            checksumType: Amazon.S3.ListPartsOutput.ChecksumType? = nil
        ) {
            self.bucket = bucket
            self.key = key
            self.uploadId = uploadId
            self.partNumberMarker = partNumberMarker
            self.nextPartNumberMarker = nextPartNumberMarker
            self.maxParts = maxParts
            self.isTruncated = isTruncated
            self.parts = parts
            self.initiator = initiator
            self.owner = owner
            self.storageClass = storageClass
            self.checksumAlgorithm = checksumAlgorithm
            self.checksumType = checksumType
        }
    }
}

extension Amazon.S3.ListPartsOutput.StorageClass {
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

extension Amazon.S3.ListPartsOutput.ChecksumAlgorithm {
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

extension Amazon.S3.ListPartsOutput.ChecksumType {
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

extension Amazon.S3.ListPartsOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    bucket: try XML.Member("Bucket", String.markup).optional(in: xml),
                    key: try XML.Member("Key", String.markup).optional(in: xml),
                    uploadId: try XML.Member("UploadId", String.markup).optional(in: xml),
                    partNumberMarker: try XML.Member("PartNumberMarker", String.markup).optional(in: xml),
                    nextPartNumberMarker: try XML.Member("NextPartNumberMarker", String.markup).optional(in: xml),
                    maxParts: try XML.Member("MaxParts", Int32.markup).optional(in: xml),
                    isTruncated: try XML.Member("IsTruncated", Bool.markup).optional(in: xml),
                    parts: try XML.Member(each: "Part", Amazon.S3.Part.markup).optional(in: xml),
                    initiator: try XML.Member("Initiator", Amazon.S3.Initiator.markup).optional(in: xml),
                    owner: try XML.Member("Owner", Amazon.S3.Owner.markup).optional(in: xml),
                    storageClass: try XML.Member("StorageClass", Amazon.S3.ListPartsOutput.StorageClass.markup).optional(in: xml),
                    checksumAlgorithm: try XML.Member("ChecksumAlgorithm", Amazon.S3.ListPartsOutput.ChecksumAlgorithm.markup).optional(in: xml),
                    checksumType: try XML.Member("ChecksumType", Amazon.S3.ListPartsOutput.ChecksumType.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Bucket", String.markup).write(value.bucket, into: &xml)
                try XML.Member("Key", String.markup).write(value.key, into: &xml)
                try XML.Member("UploadId", String.markup).write(value.uploadId, into: &xml)
                try XML.Member("PartNumberMarker", String.markup).write(value.partNumberMarker, into: &xml)
                try XML.Member("NextPartNumberMarker", String.markup).write(value.nextPartNumberMarker, into: &xml)
                try XML.Member("MaxParts", Int32.markup).write(value.maxParts, into: &xml)
                try XML.Member("IsTruncated", Bool.markup).write(value.isTruncated, into: &xml)
                try XML.Member(each: "Part", Amazon.S3.Part.markup).write(value.parts, into: &xml)
                try XML.Member("Initiator", Amazon.S3.Initiator.markup).write(value.initiator, into: &xml)
                try XML.Member("Owner", Amazon.S3.Owner.markup).write(value.owner, into: &xml)
                try XML.Member("StorageClass", Amazon.S3.ListPartsOutput.StorageClass.markup).write(value.storageClass, into: &xml)
                try XML.Member("ChecksumAlgorithm", Amazon.S3.ListPartsOutput.ChecksumAlgorithm.markup).write(value.checksumAlgorithm, into: &xml)
                try XML.Member("ChecksumType", Amazon.S3.ListPartsOutput.ChecksumType.markup).write(value.checksumType, into: &xml)
            }
        )
    }
}

extension Amazon.S3.ListPartsOutput {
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

extension Amazon.S3.ListPartsOutput {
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

extension Amazon.S3.ListPartsOutput {
    public enum ChecksumType: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case composite
        case fullObject
        case other(String)
    }
}
