public import XML

extension Amazon.S3 {
    public struct Initiator: Hashable, Sendable, XML.Coded {
        public var id: String?
        public var displayName: String?

        public init(id: String? = nil, displayName: String? = nil) {
            self.id = id
            self.displayName = displayName
        }
    }
}

extension Amazon.S3.Initiator {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    id: try XML.Member("ID", String.markup).optional(in: xml),
                    displayName: try XML.Member("DisplayName", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ID", String.markup).write(value.id, into: &xml)
                try XML.Member("DisplayName", String.markup).write(value.displayName, into: &xml)
            }
        )
    }
}
