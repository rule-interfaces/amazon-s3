public import XML

extension Amazon.S3 {
    public struct IndexDocument: Hashable, Sendable, XML.Coded {
        public var suffix: String

        public init(suffix: String) {
            self.suffix = suffix
        }
    }
}

extension Amazon.S3.IndexDocument {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    suffix: try XML.Member("Suffix", String.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Suffix", String.markup).write(value.suffix, into: &xml)
            }
        )
    }
}
