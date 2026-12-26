public import XML

extension Amazon.S3 {
    public struct ListBucketInventoryConfigurationsOutput: Hashable, Sendable, XML.Coded {
        public var continuationToken: String?
        public var inventoryConfigurationList: [Amazon.S3.InventoryConfiguration]?
        public var isTruncated: Bool?
        public var nextContinuationToken: String?

        public init(continuationToken: String? = nil, inventoryConfigurationList: [Amazon.S3.InventoryConfiguration]? = nil, isTruncated: Bool? = nil, nextContinuationToken: String? = nil) {
            self.continuationToken = continuationToken
            self.inventoryConfigurationList = inventoryConfigurationList
            self.isTruncated = isTruncated
            self.nextContinuationToken = nextContinuationToken
        }
    }
}

extension Amazon.S3.ListBucketInventoryConfigurationsOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    continuationToken: try XML.Member("ContinuationToken", String.markup).optional(in: xml),
                    inventoryConfigurationList: try XML.Member(each: "InventoryConfiguration", Amazon.S3.InventoryConfiguration.markup).optional(in: xml),
                    isTruncated: try XML.Member("IsTruncated", Bool.markup).optional(in: xml),
                    nextContinuationToken: try XML.Member("NextContinuationToken", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ContinuationToken", String.markup).write(value.continuationToken, into: &xml)
                try XML.Member(each: "InventoryConfiguration", Amazon.S3.InventoryConfiguration.markup).write(value.inventoryConfigurationList, into: &xml)
                try XML.Member("IsTruncated", Bool.markup).write(value.isTruncated, into: &xml)
                try XML.Member("NextContinuationToken", String.markup).write(value.nextContinuationToken, into: &xml)
            }
        )
    }
}
