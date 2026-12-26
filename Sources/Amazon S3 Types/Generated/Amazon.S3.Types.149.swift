public import XML

extension Amazon.S3 {
    public struct LifecycleRuleFilter: Hashable, Sendable, XML.Coded {
        public var prefix: String?
        public var tag: Amazon.S3.Tag?
        public var objectSizeGreaterThan: Int64?
        public var objectSizeLessThan: Int64?
        public var and: Amazon.S3.LifecycleRuleAndOperator?

        public init(prefix: String? = nil, tag: Amazon.S3.Tag? = nil, objectSizeGreaterThan: Int64? = nil, objectSizeLessThan: Int64? = nil, and: Amazon.S3.LifecycleRuleAndOperator? = nil) {
            self.prefix = prefix
            self.tag = tag
            self.objectSizeGreaterThan = objectSizeGreaterThan
            self.objectSizeLessThan = objectSizeLessThan
            self.and = and
        }
    }
}

extension Amazon.S3.LifecycleRuleFilter {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    tag: try XML.Member("Tag", Amazon.S3.Tag.markup).optional(in: xml),
                    objectSizeGreaterThan: try XML.Member("ObjectSizeGreaterThan", Int64.markup).optional(in: xml),
                    objectSizeLessThan: try XML.Member("ObjectSizeLessThan", Int64.markup).optional(in: xml),
                    and: try XML.Member("And", Amazon.S3.LifecycleRuleAndOperator.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Tag", Amazon.S3.Tag.markup).write(value.tag, into: &xml)
                try XML.Member("ObjectSizeGreaterThan", Int64.markup).write(value.objectSizeGreaterThan, into: &xml)
                try XML.Member("ObjectSizeLessThan", Int64.markup).write(value.objectSizeLessThan, into: &xml)
                try XML.Member("And", Amazon.S3.LifecycleRuleAndOperator.markup).write(value.and, into: &xml)
            }
        )
    }
}
