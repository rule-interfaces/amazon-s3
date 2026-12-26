public import XML

extension Amazon.S3 {
    public struct ErrorDocument: Hashable, Sendable, XML.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}

extension Amazon.S3.ErrorDocument {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    key: try XML.Member("Key", String.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Key", String.markup).write(value.key, into: &xml)
            }
        )
    }
}
