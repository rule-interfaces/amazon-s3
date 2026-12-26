public import XML

extension Amazon.S3 {
    public struct ReplicationRuleAndOperator: Hashable, Sendable, XML.Coded {
        public var prefix: String?
        public var tags: [Amazon.S3.Tag]?
        public var not: Amazon.S3.ReplicationRuleNotOperator?

        public init(prefix: String? = nil, tags: [Amazon.S3.Tag]? = nil, not: Amazon.S3.ReplicationRuleNotOperator? = nil) {
            self.prefix = prefix
            self.tags = tags
            self.not = not
        }
    }
}

extension Amazon.S3.ReplicationRuleAndOperator {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    tags: try XML.Member(each: "Tag", Amazon.S3.Tag.markup).optional(in: xml),
                    not: try XML.Member("Not", Amazon.S3.ReplicationRuleNotOperator.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member(each: "Tag", Amazon.S3.Tag.markup).write(value.tags, into: &xml)
                try XML.Member("Not", Amazon.S3.ReplicationRuleNotOperator.markup).write(value.not, into: &xml)
            }
        )
    }
}
