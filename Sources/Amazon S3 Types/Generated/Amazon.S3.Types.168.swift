public import XML

extension Amazon.S3 {
    public struct S3Location: Hashable, Sendable, XML.Coded {
        public var bucketName: String
        public var prefix: String
        public var encryption: Amazon.S3.Encryption?
        public var cannedAcl: Amazon.S3.S3Location.CannedACL?
        public var accessControlList: [Amazon.S3.Grant]?
        public var tagging: Amazon.S3.Tagging?
        public var userMetadata: [Amazon.S3.MetadataEntry]?
        public var storageClass: Amazon.S3.S3Location.StorageClass?

        public init(
            bucketName: String,
            prefix: String,
            encryption: Amazon.S3.Encryption? = nil,
            cannedAcl: Amazon.S3.S3Location.CannedACL? = nil,
            accessControlList: [Amazon.S3.Grant]? = nil,
            tagging: Amazon.S3.Tagging? = nil,
            userMetadata: [Amazon.S3.MetadataEntry]? = nil,
            storageClass: Amazon.S3.S3Location.StorageClass? = nil
        ) {
            self.bucketName = bucketName
            self.prefix = prefix
            self.encryption = encryption
            self.cannedAcl = cannedAcl
            self.accessControlList = accessControlList
            self.tagging = tagging
            self.userMetadata = userMetadata
            self.storageClass = storageClass
        }
    }
}

extension Amazon.S3.S3Location.CannedACL {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "private": .`private`
            case "public-read": .publicRead
            case "public-read-write": .publicReadWrite
            case "authenticated-read": .authenticatedRead
            case "aws-exec-read": .awsExecRead
            case "bucket-owner-read": .bucketOwnerRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`private`: "private"
        case .publicRead: "public-read"
        case .publicReadWrite: "public-read-write"
        case .authenticatedRead: "authenticated-read"
        case .awsExecRead: "aws-exec-read"
        case .bucketOwnerRead: "bucket-owner-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.S3Location.StorageClass {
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

extension Amazon.S3.S3Location {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    bucketName: try XML.Member("BucketName", String.markup).required(in: xml),
                    prefix: try XML.Member("Prefix", String.markup).required(in: xml),
                    encryption: try XML.Member("Encryption", Amazon.S3.Encryption.markup).optional(in: xml),
                    cannedAcl: try XML.Member("CannedACL", Amazon.S3.S3Location.CannedACL.markup).optional(in: xml),
                    accessControlList: try XML.Member("AccessControlList", XML.Coder.list("Grant", Amazon.S3.Grant.markup)).optional(in: xml),
                    tagging: try XML.Member("Tagging", Amazon.S3.Tagging.markup).optional(in: xml),
                    userMetadata: try XML.Member("UserMetadata", XML.Coder.list("MetadataEntry", Amazon.S3.MetadataEntry.markup)).optional(in: xml),
                    storageClass: try XML.Member("StorageClass", Amazon.S3.S3Location.StorageClass.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("BucketName", String.markup).write(value.bucketName, into: &xml)
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Encryption", Amazon.S3.Encryption.markup).write(value.encryption, into: &xml)
                try XML.Member("CannedACL", Amazon.S3.S3Location.CannedACL.markup).write(value.cannedAcl, into: &xml)
                try XML.Member("AccessControlList", XML.Coder.list("Grant", Amazon.S3.Grant.markup)).write(value.accessControlList, into: &xml)
                try XML.Member("Tagging", Amazon.S3.Tagging.markup).write(value.tagging, into: &xml)
                try XML.Member("UserMetadata", XML.Coder.list("MetadataEntry", Amazon.S3.MetadataEntry.markup)).write(value.userMetadata, into: &xml)
                try XML.Member("StorageClass", Amazon.S3.S3Location.StorageClass.markup).write(value.storageClass, into: &xml)
            }
        )
    }
}

extension Amazon.S3.S3Location {
    public enum CannedACL: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case `private`
        case publicRead
        case publicReadWrite
        case authenticatedRead
        case awsExecRead
        case bucketOwnerRead
        case bucketOwnerFullControl
        case other(String)
    }
}

extension Amazon.S3.S3Location {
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
