public import XML

extension Amazon.S3 {
    public struct CSVOutput: Hashable, Sendable, XML.Coded {
        public var quoteFields: Amazon.S3.CSVOutput.QuoteFields?
        public var quoteEscapeCharacter: String?
        public var recordDelimiter: String?
        public var fieldDelimiter: String?
        public var quoteCharacter: String?

        public init(
            quoteFields: Amazon.S3.CSVOutput.QuoteFields? = nil,
            quoteEscapeCharacter: String? = nil,
            recordDelimiter: String? = nil,
            fieldDelimiter: String? = nil,
            quoteCharacter: String? = nil
        ) {
            self.quoteFields = quoteFields
            self.quoteEscapeCharacter = quoteEscapeCharacter
            self.recordDelimiter = recordDelimiter
            self.fieldDelimiter = fieldDelimiter
            self.quoteCharacter = quoteCharacter
        }
    }
}

extension Amazon.S3.CSVOutput.QuoteFields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALWAYS": .always
            case "ASNEEDED": .asneeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "ALWAYS"
        case .asneeded: "ASNEEDED"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.CSVOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    quoteFields: try XML.Member("QuoteFields", Amazon.S3.CSVOutput.QuoteFields.markup).optional(in: xml),
                    quoteEscapeCharacter: try XML.Member("QuoteEscapeCharacter", String.markup).optional(in: xml),
                    recordDelimiter: try XML.Member("RecordDelimiter", String.markup).optional(in: xml),
                    fieldDelimiter: try XML.Member("FieldDelimiter", String.markup).optional(in: xml),
                    quoteCharacter: try XML.Member("QuoteCharacter", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("QuoteFields", Amazon.S3.CSVOutput.QuoteFields.markup).write(value.quoteFields, into: &xml)
                try XML.Member("QuoteEscapeCharacter", String.markup).write(value.quoteEscapeCharacter, into: &xml)
                try XML.Member("RecordDelimiter", String.markup).write(value.recordDelimiter, into: &xml)
                try XML.Member("FieldDelimiter", String.markup).write(value.fieldDelimiter, into: &xml)
                try XML.Member("QuoteCharacter", String.markup).write(value.quoteCharacter, into: &xml)
            }
        )
    }
}

extension Amazon.S3.CSVOutput {
    public enum QuoteFields: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case asneeded
        case other(String)
    }
}
