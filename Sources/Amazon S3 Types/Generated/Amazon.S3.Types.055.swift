public import XML

extension Amazon.S3 {
    public struct PolicyStatus: Hashable, Sendable, XML.Coded {
        public var isPublic: Bool?

        public init(isPublic: Bool? = nil) {
            self.isPublic = isPublic
        }
    }
}

extension Amazon.S3.PolicyStatus {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    isPublic: try XML.Member("IsPublic", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("IsPublic", Bool.markup).write(value.isPublic, into: &xml)
            }
        )
    }
}
