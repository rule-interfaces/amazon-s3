public import XML

extension Amazon.S3 {
    public struct MetricsConfiguration: Hashable, Sendable, XML.Coded {
        public var id: String
        public var filter: Amazon.S3.MetricsFilter?

        public init(id: String, filter: Amazon.S3.MetricsFilter? = nil) {
            self.id = id
            self.filter = filter
        }
    }
}

extension Amazon.S3.MetricsConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    id: try XML.Member("Id", String.markup).required(in: xml),
                    filter: try XML.Member("Filter", Amazon.S3.MetricsFilter.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Id", String.markup).write(value.id, into: &xml)
                try XML.Member("Filter", Amazon.S3.MetricsFilter.markup).write(value.filter, into: &xml)
            }
        )
    }
}
