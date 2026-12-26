public import XML

extension Amazon.S3 {
    public struct InventoryS3BucketDestination: Hashable, Sendable, XML.Coded {
        public var bucket: String
        public var format: Amazon.S3.InventoryS3BucketDestination.Format
        public var accountId: String?
        public var prefix: String?
        public var encryption: Amazon.S3.InventoryEncryption?

        public init(bucket: String, format: Amazon.S3.InventoryS3BucketDestination.Format, accountId: String? = nil, prefix: String? = nil, encryption: Amazon.S3.InventoryEncryption? = nil) {
            self.bucket = bucket
            self.format = format
            self.accountId = accountId
            self.prefix = prefix
            self.encryption = encryption
        }
    }
}

extension Amazon.S3.InventoryS3BucketDestination.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CSV": .csv
            case "ORC": .orc
            case "Parquet": .parquet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .csv: "CSV"
        case .orc: "ORC"
        case .parquet: "Parquet"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.InventoryS3BucketDestination {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    bucket: try XML.Member("Bucket", String.markup).required(in: xml),
                    format: try XML.Member("Format", Amazon.S3.InventoryS3BucketDestination.Format.markup).required(in: xml),
                    accountId: try XML.Member("AccountId", String.markup).optional(in: xml),
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    encryption: try XML.Member("Encryption", Amazon.S3.InventoryEncryption.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("AccountId", String.markup).write(value.accountId, into: &xml)
                try XML.Member("Bucket", String.markup).write(value.bucket, into: &xml)
                try XML.Member("Format", Amazon.S3.InventoryS3BucketDestination.Format.markup).write(value.format, into: &xml)
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Encryption", Amazon.S3.InventoryEncryption.markup).write(value.encryption, into: &xml)
            }
        )
    }
}

extension Amazon.S3.InventoryS3BucketDestination {
    public enum Format: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case csv
        case orc
        case parquet
        case other(String)
    }
}
