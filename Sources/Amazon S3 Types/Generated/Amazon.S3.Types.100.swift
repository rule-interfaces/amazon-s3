public import XML

extension Amazon.S3 {
    public struct ReplicationRuleFilter: Hashable, Sendable, XML.Coded {
        public var prefix: String?
        public var tag: Amazon.S3.Tag?
        public var and: Amazon.S3.ReplicationRuleAndOperator?
        public var not: Amazon.S3.ReplicationRuleNotOperator?

        public init(prefix: String? = nil, tag: Amazon.S3.Tag? = nil, and: Amazon.S3.ReplicationRuleAndOperator? = nil, not: Amazon.S3.ReplicationRuleNotOperator? = nil) {
            self.prefix = prefix
            self.tag = tag
            self.and = and
            self.not = not
        }
    }
}

extension Amazon.S3.ReplicationRuleFilter {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    tag: try XML.Member("Tag", Amazon.S3.Tag.markup).optional(in: xml),
                    and: try XML.Member("And", Amazon.S3.ReplicationRuleAndOperator.markup).optional(in: xml),
                    not: try XML.Member("Not", Amazon.S3.ReplicationRuleNotOperator.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Tag", Amazon.S3.Tag.markup).write(value.tag, into: &xml)
                try XML.Member("And", Amazon.S3.ReplicationRuleAndOperator.markup).write(value.and, into: &xml)
                try XML.Member("Not", Amazon.S3.ReplicationRuleNotOperator.markup).write(value.not, into: &xml)
            }
        )
    }
}
