public import XML

extension Amazon.S3 {
    public struct StatsEvent: Hashable, Sendable, XML.Coded {
        public var details: Amazon.S3.Stats?

        public init(details: Amazon.S3.Stats? = nil) {
            self.details = details
        }
    }
}

extension Amazon.S3.StatsEvent {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    details: try XML.Member(XML.Tag("Stats", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"), Amazon.S3.Stats.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(XML.Tag("Stats", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"), Amazon.S3.Stats.markup).write(value.details, into: &xml)
            }
        )
    }
}
