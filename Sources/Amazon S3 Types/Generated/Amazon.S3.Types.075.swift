public import XML

extension Amazon.S3 {
    public struct RequestProgress: Hashable, Sendable, XML.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Amazon.S3.RequestProgress {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    enabled: try XML.Member("Enabled", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Enabled", Bool.markup).write(value.enabled, into: &xml)
            }
        )
    }
}
