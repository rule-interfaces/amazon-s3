public import XML

extension Amazon.S3 {
    public struct PartitionedPrefix: Hashable, Sendable, XML.Coded {
        public var partitionDateSource: Amazon.S3.PartitionedPrefix.PartitionDateSource?

        public init(partitionDateSource: Amazon.S3.PartitionedPrefix.PartitionDateSource? = nil) {
            self.partitionDateSource = partitionDateSource
        }
    }
}

extension Amazon.S3.PartitionedPrefix.PartitionDateSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EventTime": .eventTime
            case "DeliveryTime": .deliveryTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eventTime: "EventTime"
        case .deliveryTime: "DeliveryTime"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.PartitionedPrefix {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    partitionDateSource: try XML.Member("PartitionDateSource", Amazon.S3.PartitionedPrefix.PartitionDateSource.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("PartitionDateSource", Amazon.S3.PartitionedPrefix.PartitionDateSource.markup).write(value.partitionDateSource, into: &xml)
            }
        )
    }
}

extension Amazon.S3.PartitionedPrefix {
    public enum PartitionDateSource: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case eventTime
        case deliveryTime
        case other(String)
    }
}
