public import XML

extension Amazon.S3 {
    public struct FilterRule: Hashable, Sendable, XML.Coded {
        public var name: Amazon.S3.FilterRule.Name?
        public var value: String?

        public init(name: Amazon.S3.FilterRule.Name? = nil, value: String? = nil) {
            self.name = name
            self.value = value
        }
    }
}

extension Amazon.S3.FilterRule.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prefix": .prefix
            case "suffix": .suffix
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prefix: "prefix"
        case .suffix: "suffix"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.FilterRule {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    name: try XML.Member("Name", Amazon.S3.FilterRule.Name.markup).optional(in: xml),
                    value: try XML.Member("Value", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Name", Amazon.S3.FilterRule.Name.markup).write(value.name, into: &xml)
                try XML.Member("Value", String.markup).write(value.value, into: &xml)
            }
        )
    }
}

extension Amazon.S3.FilterRule {
    public enum Name: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case prefix
        case suffix
        case other(String)
    }
}
