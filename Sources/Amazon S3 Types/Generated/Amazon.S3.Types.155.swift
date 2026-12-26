public import XML

extension Amazon.S3 {
    public struct ReplicationRuleNotOperator: Hashable, Sendable, XML.Coded {
        public var prefix: String?
        public var tag: Amazon.S3.Tag?
        public var or: Amazon.S3.ReplicationRuleOrOperator?

        public init(prefix: String? = nil, tag: Amazon.S3.Tag? = nil, or: Amazon.S3.ReplicationRuleOrOperator? = nil) {
            self.prefix = prefix
            self.tag = tag
            self.or = or
        }
    }
}

extension Amazon.S3.ReplicationRuleNotOperator {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    tag: try XML.Member("Tag", Amazon.S3.Tag.markup).optional(in: xml),
                    or: try XML.Member("Or", Amazon.S3.ReplicationRuleOrOperator.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Tag", Amazon.S3.Tag.markup).write(value.tag, into: &xml)
                try XML.Member("Or", Amazon.S3.ReplicationRuleOrOperator.markup).write(value.or, into: &xml)
            }
        )
    }
}
