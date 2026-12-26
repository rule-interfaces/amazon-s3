public import XML

extension Amazon.S3 {
    public struct LocationInfo: Hashable, Sendable, XML.Coded {
        public var type: Amazon.S3.LocationInfo.TypeValue?
        public var name: String?

        public init(type: Amazon.S3.LocationInfo.TypeValue? = nil, name: String? = nil) {
            self.type = type
            self.name = name
        }
    }
}

extension Amazon.S3.LocationInfo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AvailabilityZone": .availabilityZone
            case "LocalZone": .localZone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .availabilityZone: "AvailabilityZone"
        case .localZone: "LocalZone"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.LocationInfo {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    type: try XML.Member("Type", Amazon.S3.LocationInfo.TypeValue.markup).optional(in: xml),
                    name: try XML.Member("Name", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Type", Amazon.S3.LocationInfo.TypeValue.markup).write(value.type, into: &xml)
                try XML.Member("Name", String.markup).write(value.name, into: &xml)
            }
        )
    }
}

extension Amazon.S3.LocationInfo {
    public enum TypeValue: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case availabilityZone
        case localZone
        case other(String)
    }
}
