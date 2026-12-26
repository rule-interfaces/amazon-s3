public import XML

extension Amazon.S3 {
    public struct OwnershipControls: Hashable, Sendable, XML.Coded {
        public var rules: [Amazon.S3.OwnershipControlsRule]

        public init(rules: [Amazon.S3.OwnershipControlsRule]) {
            self.rules = rules
        }
    }
}

extension Amazon.S3.OwnershipControls {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    rules: try XML.Member(each: "Rule", Amazon.S3.OwnershipControlsRule.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "Rule", Amazon.S3.OwnershipControlsRule.markup).write(value.rules, into: &xml)
            }
        )
    }
}
