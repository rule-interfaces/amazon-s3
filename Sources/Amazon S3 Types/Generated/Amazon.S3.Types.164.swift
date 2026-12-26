public import XML

extension Amazon.S3 {
    public struct S3KeyFilter: Hashable, Sendable, XML.Coded {
        public var filterRules: [Amazon.S3.FilterRule]?

        public init(filterRules: [Amazon.S3.FilterRule]? = nil) {
            self.filterRules = filterRules
        }
    }
}

extension Amazon.S3.S3KeyFilter {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    filterRules: try XML.Member(each: "FilterRule", Amazon.S3.FilterRule.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "FilterRule", Amazon.S3.FilterRule.markup).write(value.filterRules, into: &xml)
            }
        )
    }
}
