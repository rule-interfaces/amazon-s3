public import XML

extension Amazon.S3 {
    public struct GetObjectAttributesOutput: Hashable, Sendable, XML.Coded {
        public var eTag: String?
        public var checksum: Amazon.S3.Checksum?
        public var objectParts: Amazon.S3.GetObjectAttributesParts?
        public var storageClass: Amazon.S3.GetObjectAttributesOutput.StorageClass?
        public var objectSize: Int64?

        public init(
            eTag: String? = nil,
            checksum: Amazon.S3.Checksum? = nil,
            objectParts: Amazon.S3.GetObjectAttributesParts? = nil,
            storageClass: Amazon.S3.GetObjectAttributesOutput.StorageClass? = nil,
            objectSize: Int64? = nil
        ) {
            self.eTag = eTag
            self.checksum = checksum
            self.objectParts = objectParts
            self.storageClass = storageClass
            self.objectSize = objectSize
        }
    }
}

extension Amazon.S3.GetObjectAttributesOutput.StorageClass {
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

extension Amazon.S3.GetObjectAttributesOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    eTag: try XML.Member("ETag", String.markup).optional(in: xml),
                    checksum: try XML.Member("Checksum", Amazon.S3.Checksum.markup).optional(in: xml),
                    objectParts: try XML.Member("ObjectParts", Amazon.S3.GetObjectAttributesParts.markup).optional(in: xml),
                    storageClass: try XML.Member("StorageClass", Amazon.S3.GetObjectAttributesOutput.StorageClass.markup).optional(in: xml),
                    objectSize: try XML.Member("ObjectSize", Int64.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ETag", String.markup).write(value.eTag, into: &xml)
                try XML.Member("Checksum", Amazon.S3.Checksum.markup).write(value.checksum, into: &xml)
                try XML.Member("ObjectParts", Amazon.S3.GetObjectAttributesParts.markup).write(value.objectParts, into: &xml)
                try XML.Member("StorageClass", Amazon.S3.GetObjectAttributesOutput.StorageClass.markup).write(value.storageClass, into: &xml)
                try XML.Member("ObjectSize", Int64.markup).write(value.objectSize, into: &xml)
            }
        )
    }
}

extension Amazon.S3.GetObjectAttributesOutput {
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
