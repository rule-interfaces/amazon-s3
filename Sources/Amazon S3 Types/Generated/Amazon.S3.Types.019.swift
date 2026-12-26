public import XML

extension Amazon.S3 {
    public struct InventoryFilter: Hashable, Sendable, XML.Coded {
        public var prefix: String

        public init(prefix: String) {
            self.prefix = prefix
        }
    }
}

extension Amazon.S3.InventoryFilter {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    prefix: try XML.Member("Prefix", String.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
            }
        )
    }
}
