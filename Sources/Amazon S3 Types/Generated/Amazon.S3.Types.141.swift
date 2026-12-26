public import XML

extension Amazon.S3 {
    public struct DestinationResult: Hashable, Sendable, XML.Coded {
        public var tableBucketType: Amazon.S3.DestinationResult.TableBucketType?
        public var tableBucketArn: String?
        public var tableNamespace: String?

        public init(tableBucketType: Amazon.S3.DestinationResult.TableBucketType? = nil, tableBucketArn: String? = nil, tableNamespace: String? = nil) {
            self.tableBucketType = tableBucketType
            self.tableBucketArn = tableBucketArn
            self.tableNamespace = tableNamespace
        }
    }
}

extension Amazon.S3.DestinationResult.TableBucketType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "customer": .customer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .customer: "customer"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.DestinationResult {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    tableBucketType: try XML.Member("TableBucketType", Amazon.S3.DestinationResult.TableBucketType.markup).optional(in: xml),
                    tableBucketArn: try XML.Member("TableBucketArn", String.markup).optional(in: xml),
                    tableNamespace: try XML.Member("TableNamespace", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("TableBucketType", Amazon.S3.DestinationResult.TableBucketType.markup).write(value.tableBucketType, into: &xml)
                try XML.Member("TableBucketArn", String.markup).write(value.tableBucketArn, into: &xml)
                try XML.Member("TableNamespace", String.markup).write(value.tableNamespace, into: &xml)
            }
        )
    }
}

extension Amazon.S3.DestinationResult {
    public enum TableBucketType: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case customer
        case other(String)
    }
}
