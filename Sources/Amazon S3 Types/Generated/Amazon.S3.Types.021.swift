public import XML

extension Amazon.S3 {
    public struct GetBucketLifecycleConfigurationOutput: Hashable, Sendable, XML.Coded {
        public var rules: [Amazon.S3.LifecycleRule]?

        public init(rules: [Amazon.S3.LifecycleRule]? = nil) {
            self.rules = rules
        }
    }
}

extension Amazon.S3.GetBucketLifecycleConfigurationOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    rules: try XML.Member(each: "Rule", Amazon.S3.LifecycleRule.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "Rule", Amazon.S3.LifecycleRule.markup).write(value.rules, into: &xml)
            }
        )
    }
}
