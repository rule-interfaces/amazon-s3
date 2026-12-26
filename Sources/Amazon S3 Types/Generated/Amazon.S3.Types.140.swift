public import XML

extension Amazon.S3 {
    public struct BucketInfo: Hashable, Sendable, XML.Coded {
        public var dataRedundancy: Amazon.S3.BucketInfo.DataRedundancy?
        public var type: String?

        public init(dataRedundancy: Amazon.S3.BucketInfo.DataRedundancy? = nil, type: String? = nil) {
            self.dataRedundancy = dataRedundancy
            self.type = type
        }
    }
}

extension Amazon.S3.BucketInfo.DataRedundancy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SingleAvailabilityZone": .singleAvailabilityZone
            case "SingleLocalZone": .singleLocalZone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .singleAvailabilityZone: "SingleAvailabilityZone"
        case .singleLocalZone: "SingleLocalZone"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.BucketInfo {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    dataRedundancy: try XML.Member("DataRedundancy", Amazon.S3.BucketInfo.DataRedundancy.markup).optional(in: xml),
                    type: try XML.Member("Type", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("DataRedundancy", Amazon.S3.BucketInfo.DataRedundancy.markup).write(value.dataRedundancy, into: &xml)
                try XML.Member("Type", String.markup).write(value.type, into: &xml)
            }
        )
    }
}

extension Amazon.S3.BucketInfo {
    public enum DataRedundancy: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case singleAvailabilityZone
        case singleLocalZone
        case other(String)
    }
}
