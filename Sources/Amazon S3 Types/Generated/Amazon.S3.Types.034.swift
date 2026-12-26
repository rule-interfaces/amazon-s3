public import XML

extension Amazon.S3 {
    public struct RoutingRule: Hashable, Sendable, XML.Coded {
        public var redirect: Amazon.S3.Redirect
        public var condition: Amazon.S3.Condition?

        public init(redirect: Amazon.S3.Redirect, condition: Amazon.S3.Condition? = nil) {
            self.redirect = redirect
            self.condition = condition
        }
    }
}

extension Amazon.S3.RoutingRule {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    redirect: try XML.Member("Redirect", Amazon.S3.Redirect.markup).required(in: xml),
                    condition: try XML.Member("Condition", Amazon.S3.Condition.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Condition", Amazon.S3.Condition.markup).write(value.condition, into: &xml)
                try XML.Member("Redirect", Amazon.S3.Redirect.markup).write(value.redirect, into: &xml)
            }
        )
    }
}
