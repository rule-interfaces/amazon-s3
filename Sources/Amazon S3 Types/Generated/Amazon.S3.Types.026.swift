public import XML

extension Amazon.S3 {
    public struct ReplicationConfiguration: Hashable, Sendable, XML.Coded {
        public var role: String
        public var rules: [Amazon.S3.ReplicationRule]

        public init(role: String, rules: [Amazon.S3.ReplicationRule]) {
            self.role = role
            self.rules = rules
        }
    }
}

extension Amazon.S3.ReplicationConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    role: try XML.Member("Role", String.markup).required(in: xml),
                    rules: try XML.Member(each: "Rule", Amazon.S3.ReplicationRule.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Role", String.markup).write(value.role, into: &xml)
                try XML.Member(each: "Rule", Amazon.S3.ReplicationRule.markup).write(value.rules, into: &xml)
            }
        )
    }
}
