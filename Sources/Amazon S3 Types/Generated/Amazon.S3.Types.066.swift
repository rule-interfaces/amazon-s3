public import XML

extension Amazon.S3 {
    public struct ListBucketMetricsConfigurationsOutput: Hashable, Sendable, XML.Coded {
        public var isTruncated: Bool?
        public var continuationToken: String?
        public var nextContinuationToken: String?
        public var metricsConfigurationList: [Amazon.S3.MetricsConfiguration]?

        public init(isTruncated: Bool? = nil, continuationToken: String? = nil, nextContinuationToken: String? = nil, metricsConfigurationList: [Amazon.S3.MetricsConfiguration]? = nil) {
            self.isTruncated = isTruncated
            self.continuationToken = continuationToken
            self.nextContinuationToken = nextContinuationToken
            self.metricsConfigurationList = metricsConfigurationList
        }
    }
}

extension Amazon.S3.ListBucketMetricsConfigurationsOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    isTruncated: try XML.Member("IsTruncated", Bool.markup).optional(in: xml),
                    continuationToken: try XML.Member("ContinuationToken", String.markup).optional(in: xml),
                    nextContinuationToken: try XML.Member("NextContinuationToken", String.markup).optional(in: xml),
                    metricsConfigurationList: try XML.Member(each: "MetricsConfiguration", Amazon.S3.MetricsConfiguration.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("IsTruncated", Bool.markup).write(value.isTruncated, into: &xml)
                try XML.Member("ContinuationToken", String.markup).write(value.continuationToken, into: &xml)
                try XML.Member("NextContinuationToken", String.markup).write(value.nextContinuationToken, into: &xml)
                try XML.Member(each: "MetricsConfiguration", Amazon.S3.MetricsConfiguration.markup).write(value.metricsConfigurationList, into: &xml)
            }
        )
    }
}
