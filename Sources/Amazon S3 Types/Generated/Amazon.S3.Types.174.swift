public import XML

extension Amazon.S3 {
    public struct ReplicationRuleOrOperator: Hashable, Sendable, XML.Coded {
        public var prefixes: [String]?
        public var tags: [Amazon.S3.Tag]?

        public init(prefixes: [String]? = nil, tags: [Amazon.S3.Tag]? = nil) {
            self.prefixes = prefixes
            self.tags = tags
        }
    }
}

extension Amazon.S3.ReplicationRuleOrOperator {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    prefixes: try XML.Member(each: "Prefix", String.markup).optional(in: xml),
                    tags: try XML.Member(each: "Tag", Amazon.S3.Tag.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "Prefix", String.markup).write(value.prefixes, into: &xml)
                try XML.Member(each: "Tag", Amazon.S3.Tag.markup).write(value.tags, into: &xml)
            }
        )
    }
}
