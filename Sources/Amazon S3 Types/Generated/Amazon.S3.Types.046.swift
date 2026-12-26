public import XML

extension Amazon.S3 {
    public struct IntelligentTieringConfiguration: Hashable, Sendable, XML.Coded {
        public var id: String
        public var status: Amazon.S3.IntelligentTieringConfiguration.Status
        public var tierings: [Amazon.S3.Tiering]
        public var filter: Amazon.S3.IntelligentTieringFilter?

        public init(id: String, status: Amazon.S3.IntelligentTieringConfiguration.Status, tierings: [Amazon.S3.Tiering], filter: Amazon.S3.IntelligentTieringFilter? = nil) {
            self.id = id
            self.status = status
            self.tierings = tierings
            self.filter = filter
        }
    }
}

extension Amazon.S3.IntelligentTieringConfiguration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Enabled": .enabled
            case "Disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "Enabled"
        case .disabled: "Disabled"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.IntelligentTieringConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    id: try XML.Member("Id", String.markup).required(in: xml),
                    status: try XML.Member("Status", Amazon.S3.IntelligentTieringConfiguration.Status.markup).required(in: xml),
                    tierings: try XML.Member(each: "Tiering", Amazon.S3.Tiering.markup).required(in: xml),
                    filter: try XML.Member("Filter", Amazon.S3.IntelligentTieringFilter.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Id", String.markup).write(value.id, into: &xml)
                try XML.Member("Filter", Amazon.S3.IntelligentTieringFilter.markup).write(value.filter, into: &xml)
                try XML.Member("Status", Amazon.S3.IntelligentTieringConfiguration.Status.markup).write(value.status, into: &xml)
                try XML.Member(each: "Tiering", Amazon.S3.Tiering.markup).write(value.tierings, into: &xml)
            }
        )
    }
}

extension Amazon.S3.IntelligentTieringConfiguration {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
