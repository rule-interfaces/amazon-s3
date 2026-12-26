public import XML

extension Amazon.S3 {
    public struct MetricsAndOperator: Hashable, Sendable, XML.Coded {
        public var prefix: String?
        public var tags: [Amazon.S3.Tag]?
        public var accessPointArn: String?

        public init(prefix: String? = nil, tags: [Amazon.S3.Tag]? = nil, accessPointArn: String? = nil) {
            self.prefix = prefix
            self.tags = tags
            self.accessPointArn = accessPointArn
        }
    }
}

extension Amazon.S3.MetricsAndOperator {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    tags: try XML.Member(each: "Tag", Amazon.S3.Tag.markup).optional(in: xml),
                    accessPointArn: try XML.Member("AccessPointArn", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member(each: "Tag", Amazon.S3.Tag.markup).write(value.tags, into: &xml)
                try XML.Member("AccessPointArn", String.markup).write(value.accessPointArn, into: &xml)
            }
        )
    }
}
