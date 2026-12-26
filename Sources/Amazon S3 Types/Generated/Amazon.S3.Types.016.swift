public import XML

extension Amazon.S3 {
    public struct IntelligentTieringFilter: Hashable, Sendable, XML.Coded {
        public var prefix: String?
        public var tag: Amazon.S3.Tag?
        public var and: Amazon.S3.IntelligentTieringAndOperator?

        public init(prefix: String? = nil, tag: Amazon.S3.Tag? = nil, and: Amazon.S3.IntelligentTieringAndOperator? = nil) {
            self.prefix = prefix
            self.tag = tag
            self.and = and
        }
    }
}

extension Amazon.S3.IntelligentTieringFilter {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    tag: try XML.Member("Tag", Amazon.S3.Tag.markup).optional(in: xml),
                    and: try XML.Member("And", Amazon.S3.IntelligentTieringAndOperator.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Tag", Amazon.S3.Tag.markup).write(value.tag, into: &xml)
                try XML.Member("And", Amazon.S3.IntelligentTieringAndOperator.markup).write(value.and, into: &xml)
            }
        )
    }
}
