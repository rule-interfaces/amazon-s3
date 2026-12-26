public import XML

extension Amazon.S3 {
    public struct JSONOutput: Hashable, Sendable, XML.Coded {
        public var recordDelimiter: String?

        public init(recordDelimiter: String? = nil) {
            self.recordDelimiter = recordDelimiter
        }
    }
}

extension Amazon.S3.JSONOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    recordDelimiter: try XML.Member("RecordDelimiter", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("RecordDelimiter", String.markup).write(value.recordDelimiter, into: &xml)
            }
        )
    }
}
