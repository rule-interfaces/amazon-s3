public import XML

extension Amazon.S3 {
    public struct LifecycleRuleAndOperator: Hashable, Sendable, XML.Coded {
        public var prefix: String?
        public var tags: [Amazon.S3.Tag]?
        public var objectSizeGreaterThan: Int64?
        public var objectSizeLessThan: Int64?

        public init(prefix: String? = nil, tags: [Amazon.S3.Tag]? = nil, objectSizeGreaterThan: Int64? = nil, objectSizeLessThan: Int64? = nil) {
            self.prefix = prefix
            self.tags = tags
            self.objectSizeGreaterThan = objectSizeGreaterThan
            self.objectSizeLessThan = objectSizeLessThan
        }
    }
}

extension Amazon.S3.LifecycleRuleAndOperator {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    tags: try XML.Member(each: "Tag", Amazon.S3.Tag.markup).optional(in: xml),
                    objectSizeGreaterThan: try XML.Member("ObjectSizeGreaterThan", Int64.markup).optional(in: xml),
                    objectSizeLessThan: try XML.Member("ObjectSizeLessThan", Int64.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member(each: "Tag", Amazon.S3.Tag.markup).write(value.tags, into: &xml)
                try XML.Member("ObjectSizeGreaterThan", Int64.markup).write(value.objectSizeGreaterThan, into: &xml)
                try XML.Member("ObjectSizeLessThan", Int64.markup).write(value.objectSizeLessThan, into: &xml)
            }
        )
    }
}
