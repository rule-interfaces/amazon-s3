public import XML

extension Amazon.S3 {
    public struct JSONInput: Hashable, Sendable, XML.Coded {
        public var type: Amazon.S3.JSONInput.TypeValue?

        public init(type: Amazon.S3.JSONInput.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Amazon.S3.JSONInput.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DOCUMENT": .document
            case "LINES": .lines
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .document: "DOCUMENT"
        case .lines: "LINES"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.JSONInput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    type: try XML.Member("Type", Amazon.S3.JSONInput.TypeValue.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Type", Amazon.S3.JSONInput.TypeValue.markup).write(value.type, into: &xml)
            }
        )
    }
}

extension Amazon.S3.JSONInput {
    public enum TypeValue: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case document
        case lines
        case other(String)
    }
}
