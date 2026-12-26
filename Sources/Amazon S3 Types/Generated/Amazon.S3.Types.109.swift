public import XML

extension Amazon.S3 {
    public struct Owner: Hashable, Sendable, XML.Coded {
        public var displayName: String?
        public var id: String?

        public init(displayName: String? = nil, id: String? = nil) {
            self.displayName = displayName
            self.id = id
        }
    }
}

extension Amazon.S3.Owner {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    displayName: try XML.Member("DisplayName", String.markup).optional(in: xml),
                    id: try XML.Member("ID", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("DisplayName", String.markup).write(value.displayName, into: &xml)
                try XML.Member("ID", String.markup).write(value.id, into: &xml)
            }
        )
    }
}
