public import XML

extension Amazon.S3 {
    public struct GetBucketCorsOutput: Hashable, Sendable, XML.Coded {
        public var corsRules: [Amazon.S3.CORSRule]?

        public init(corsRules: [Amazon.S3.CORSRule]? = nil) {
            self.corsRules = corsRules
        }
    }
}

extension Amazon.S3.GetBucketCorsOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    corsRules: try XML.Member(each: "CORSRule", Amazon.S3.CORSRule.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "CORSRule", Amazon.S3.CORSRule.markup).write(value.corsRules, into: &xml)
            }
        )
    }
}
