public import XML

extension Amazon.S3 {
    public struct ListBucketIntelligentTieringConfigurationsOutput: Hashable, Sendable, XML.Coded {
        public var isTruncated: Bool?
        public var continuationToken: String?
        public var nextContinuationToken: String?
        public var intelligentTieringConfigurationList: [Amazon.S3.IntelligentTieringConfiguration]?

        public init(
            isTruncated: Bool? = nil,
            continuationToken: String? = nil,
            nextContinuationToken: String? = nil,
            intelligentTieringConfigurationList: [Amazon.S3.IntelligentTieringConfiguration]? = nil
        ) {
            self.isTruncated = isTruncated
            self.continuationToken = continuationToken
            self.nextContinuationToken = nextContinuationToken
            self.intelligentTieringConfigurationList = intelligentTieringConfigurationList
        }
    }
}

extension Amazon.S3.ListBucketIntelligentTieringConfigurationsOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    isTruncated: try XML.Member("IsTruncated", Bool.markup).optional(in: xml),
                    continuationToken: try XML.Member("ContinuationToken", String.markup).optional(in: xml),
                    nextContinuationToken: try XML.Member("NextContinuationToken", String.markup).optional(in: xml),
                    intelligentTieringConfigurationList: try XML.Member(each: "IntelligentTieringConfiguration", Amazon.S3.IntelligentTieringConfiguration.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("IsTruncated", Bool.markup).write(value.isTruncated, into: &xml)
                try XML.Member("ContinuationToken", String.markup).write(value.continuationToken, into: &xml)
                try XML.Member("NextContinuationToken", String.markup).write(value.nextContinuationToken, into: &xml)
                try XML.Member(each: "IntelligentTieringConfiguration", Amazon.S3.IntelligentTieringConfiguration.markup).write(value.intelligentTieringConfigurationList, into: &xml)
            }
        )
    }
}
