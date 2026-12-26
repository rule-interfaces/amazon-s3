public import XML

extension Amazon.S3 {
    public struct CSVInput: Hashable, Sendable, XML.Coded {
        public var fileHeaderInfo: Amazon.S3.CSVInput.FileHeaderInfo?
        public var comments: String?
        public var quoteEscapeCharacter: String?
        public var recordDelimiter: String?
        public var fieldDelimiter: String?
        public var quoteCharacter: String?
        public var allowQuotedRecordDelimiter: Bool?

        public init(
            fileHeaderInfo: Amazon.S3.CSVInput.FileHeaderInfo? = nil,
            comments: String? = nil,
            quoteEscapeCharacter: String? = nil,
            recordDelimiter: String? = nil,
            fieldDelimiter: String? = nil,
            quoteCharacter: String? = nil,
            allowQuotedRecordDelimiter: Bool? = nil
        ) {
            self.fileHeaderInfo = fileHeaderInfo
            self.comments = comments
            self.quoteEscapeCharacter = quoteEscapeCharacter
            self.recordDelimiter = recordDelimiter
            self.fieldDelimiter = fieldDelimiter
            self.quoteCharacter = quoteCharacter
            self.allowQuotedRecordDelimiter = allowQuotedRecordDelimiter
        }
    }
}

extension Amazon.S3.CSVInput.FileHeaderInfo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USE": .use
            case "IGNORE": .ignore
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .use: "USE"
        case .ignore: "IGNORE"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.CSVInput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    fileHeaderInfo: try XML.Member("FileHeaderInfo", Amazon.S3.CSVInput.FileHeaderInfo.markup).optional(in: xml),
                    comments: try XML.Member("Comments", String.markup).optional(in: xml),
                    quoteEscapeCharacter: try XML.Member("QuoteEscapeCharacter", String.markup).optional(in: xml),
                    recordDelimiter: try XML.Member("RecordDelimiter", String.markup).optional(in: xml),
                    fieldDelimiter: try XML.Member("FieldDelimiter", String.markup).optional(in: xml),
                    quoteCharacter: try XML.Member("QuoteCharacter", String.markup).optional(in: xml),
                    allowQuotedRecordDelimiter: try XML.Member("AllowQuotedRecordDelimiter", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("FileHeaderInfo", Amazon.S3.CSVInput.FileHeaderInfo.markup).write(value.fileHeaderInfo, into: &xml)
                try XML.Member("Comments", String.markup).write(value.comments, into: &xml)
                try XML.Member("QuoteEscapeCharacter", String.markup).write(value.quoteEscapeCharacter, into: &xml)
                try XML.Member("RecordDelimiter", String.markup).write(value.recordDelimiter, into: &xml)
                try XML.Member("FieldDelimiter", String.markup).write(value.fieldDelimiter, into: &xml)
                try XML.Member("QuoteCharacter", String.markup).write(value.quoteCharacter, into: &xml)
                try XML.Member("AllowQuotedRecordDelimiter", Bool.markup).write(value.allowQuotedRecordDelimiter, into: &xml)
            }
        )
    }
}

extension Amazon.S3.CSVInput {
    public enum FileHeaderInfo: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case use
        case ignore
        case none
        case other(String)
    }
}
