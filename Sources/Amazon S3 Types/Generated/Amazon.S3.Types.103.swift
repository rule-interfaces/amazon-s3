public import XML

extension Amazon.S3 {
    public struct Destination: Hashable, Sendable, XML.Coded {
        public var bucket: String
        public var account: String?
        public var storageClass: Amazon.S3.Destination.StorageClass?
        public var accessControlTranslation: Amazon.S3.AccessControlTranslation?
        public var encryptionConfiguration: Amazon.S3.EncryptionConfiguration?
        public var replicationTime: Amazon.S3.ReplicationTime?
        public var metrics: Amazon.S3.Metrics?

        public init(
            bucket: String,
            account: String? = nil,
            storageClass: Amazon.S3.Destination.StorageClass? = nil,
            accessControlTranslation: Amazon.S3.AccessControlTranslation? = nil,
            encryptionConfiguration: Amazon.S3.EncryptionConfiguration? = nil,
            replicationTime: Amazon.S3.ReplicationTime? = nil,
            metrics: Amazon.S3.Metrics? = nil
        ) {
            self.bucket = bucket
            self.account = account
            self.storageClass = storageClass
            self.accessControlTranslation = accessControlTranslation
            self.encryptionConfiguration = encryptionConfiguration
            self.replicationTime = replicationTime
            self.metrics = metrics
        }
    }
}

extension Amazon.S3.Destination.StorageClass {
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

extension Amazon.S3.Destination {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    bucket: try XML.Member("Bucket", String.markup).required(in: xml),
                    account: try XML.Member("Account", String.markup).optional(in: xml),
                    storageClass: try XML.Member("StorageClass", Amazon.S3.Destination.StorageClass.markup).optional(in: xml),
                    accessControlTranslation: try XML.Member("AccessControlTranslation", Amazon.S3.AccessControlTranslation.markup).optional(in: xml),
                    encryptionConfiguration: try XML.Member("EncryptionConfiguration", Amazon.S3.EncryptionConfiguration.markup).optional(in: xml),
                    replicationTime: try XML.Member("ReplicationTime", Amazon.S3.ReplicationTime.markup).optional(in: xml),
                    metrics: try XML.Member("Metrics", Amazon.S3.Metrics.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Bucket", String.markup).write(value.bucket, into: &xml)
                try XML.Member("Account", String.markup).write(value.account, into: &xml)
                try XML.Member("StorageClass", Amazon.S3.Destination.StorageClass.markup).write(value.storageClass, into: &xml)
                try XML.Member("AccessControlTranslation", Amazon.S3.AccessControlTranslation.markup).write(value.accessControlTranslation, into: &xml)
                try XML.Member("EncryptionConfiguration", Amazon.S3.EncryptionConfiguration.markup).write(value.encryptionConfiguration, into: &xml)
                try XML.Member("ReplicationTime", Amazon.S3.ReplicationTime.markup).write(value.replicationTime, into: &xml)
                try XML.Member("Metrics", Amazon.S3.Metrics.markup).write(value.metrics, into: &xml)
            }
        )
    }
}

extension Amazon.S3.Destination {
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
