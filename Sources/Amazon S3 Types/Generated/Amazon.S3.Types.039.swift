public import XML

extension Amazon.S3 {
    public struct PublicAccessBlockConfiguration: Hashable, Sendable, XML.Coded {
        public var blockPublicAcls: Bool?
        public var ignorePublicAcls: Bool?
        public var blockPublicPolicy: Bool?
        public var restrictPublicBuckets: Bool?

        public init(blockPublicAcls: Bool? = nil, ignorePublicAcls: Bool? = nil, blockPublicPolicy: Bool? = nil, restrictPublicBuckets: Bool? = nil) {
            self.blockPublicAcls = blockPublicAcls
            self.ignorePublicAcls = ignorePublicAcls
            self.blockPublicPolicy = blockPublicPolicy
            self.restrictPublicBuckets = restrictPublicBuckets
        }
    }
}

extension Amazon.S3.PublicAccessBlockConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    blockPublicAcls: try XML.Member("BlockPublicAcls", Bool.markup).optional(in: xml),
                    ignorePublicAcls: try XML.Member("IgnorePublicAcls", Bool.markup).optional(in: xml),
                    blockPublicPolicy: try XML.Member("BlockPublicPolicy", Bool.markup).optional(in: xml),
                    restrictPublicBuckets: try XML.Member("RestrictPublicBuckets", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("BlockPublicAcls", Bool.markup).write(value.blockPublicAcls, into: &xml)
                try XML.Member("IgnorePublicAcls", Bool.markup).write(value.ignorePublicAcls, into: &xml)
                try XML.Member("BlockPublicPolicy", Bool.markup).write(value.blockPublicPolicy, into: &xml)
                try XML.Member("RestrictPublicBuckets", Bool.markup).write(value.restrictPublicBuckets, into: &xml)
            }
        )
    }
}
