public import XML

extension Amazon.S3 {
    public struct Tag: Hashable, Sendable, XML.Coded {
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Amazon.S3.Tag {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    key: try XML.Member("Key", String.markup).required(in: xml),
                    value: try XML.Member("Value", String.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Key", String.markup).write(value.key, into: &xml)
                try XML.Member("Value", String.markup).write(value.value, into: &xml)
            }
        )
    }
}
