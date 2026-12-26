public import XML

extension Amazon.S3 {
    public struct ServerSideEncryptionConfiguration: Hashable, Sendable, XML.Coded {
        public var rules: [Amazon.S3.ServerSideEncryptionRule]

        public init(rules: [Amazon.S3.ServerSideEncryptionRule]) {
            self.rules = rules
        }
    }
}

extension Amazon.S3.ServerSideEncryptionConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    rules: try XML.Member(each: "Rule", Amazon.S3.ServerSideEncryptionRule.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "Rule", Amazon.S3.ServerSideEncryptionRule.markup).write(value.rules, into: &xml)
            }
        )
    }
}
