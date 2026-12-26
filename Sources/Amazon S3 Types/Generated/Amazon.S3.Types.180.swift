public import XML

extension Amazon.S3 {
    public struct MetadataEntry: Hashable, Sendable, XML.Coded {
        public var name: String?
        public var value: String?

        public init(name: String? = nil, value: String? = nil) {
            self.name = name
            self.value = value
        }
    }
}

extension Amazon.S3.MetadataEntry {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    name: try XML.Member("Name", String.markup).optional(in: xml),
                    value: try XML.Member("Value", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Name", String.markup).write(value.name, into: &xml)
                try XML.Member("Value", String.markup).write(value.value, into: &xml)
            }
        )
    }
}
