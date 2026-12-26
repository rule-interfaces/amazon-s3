public import XML

extension Amazon.S3 {
    public struct ReplicationTimeValue: Hashable, Sendable, XML.Coded {
        public var minutes: Int32?

        public init(minutes: Int32? = nil) {
            self.minutes = minutes
        }
    }
}

extension Amazon.S3.ReplicationTimeValue {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    minutes: try XML.Member("Minutes", Int32.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Minutes", Int32.markup).write(value.minutes, into: &xml)
            }
        )
    }
}
