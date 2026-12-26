public import XML

extension Amazon.S3 {
    public struct ListBucketAnalyticsConfigurationsOutput: Hashable, Sendable, XML.Coded {
        public var isTruncated: Bool?
        public var continuationToken: String?
        public var nextContinuationToken: String?
        public var analyticsConfigurationList: [Amazon.S3.AnalyticsConfiguration]?

        public init(isTruncated: Bool? = nil, continuationToken: String? = nil, nextContinuationToken: String? = nil, analyticsConfigurationList: [Amazon.S3.AnalyticsConfiguration]? = nil) {
            self.isTruncated = isTruncated
            self.continuationToken = continuationToken
            self.nextContinuationToken = nextContinuationToken
            self.analyticsConfigurationList = analyticsConfigurationList
        }
    }
}

extension Amazon.S3.ListBucketAnalyticsConfigurationsOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    isTruncated: try XML.Member("IsTruncated", Bool.markup).optional(in: xml),
                    continuationToken: try XML.Member("ContinuationToken", String.markup).optional(in: xml),
                    nextContinuationToken: try XML.Member("NextContinuationToken", String.markup).optional(in: xml),
                    analyticsConfigurationList: try XML.Member(each: "AnalyticsConfiguration", Amazon.S3.AnalyticsConfiguration.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("IsTruncated", Bool.markup).write(value.isTruncated, into: &xml)
                try XML.Member("ContinuationToken", String.markup).write(value.continuationToken, into: &xml)
                try XML.Member("NextContinuationToken", String.markup).write(value.nextContinuationToken, into: &xml)
                try XML.Member(each: "AnalyticsConfiguration", Amazon.S3.AnalyticsConfiguration.markup).write(value.analyticsConfigurationList, into: &xml)
            }
        )
    }
}
