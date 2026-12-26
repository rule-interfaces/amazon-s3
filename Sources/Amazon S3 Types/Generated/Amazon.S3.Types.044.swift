public import XML

extension Amazon.S3 {
    public struct AnalyticsConfiguration: Hashable, Sendable, XML.Coded {
        public var id: String
        public var storageClassAnalysis: Amazon.S3.StorageClassAnalysis
        public var filter: Amazon.S3.AnalyticsFilter?

        public init(id: String, storageClassAnalysis: Amazon.S3.StorageClassAnalysis, filter: Amazon.S3.AnalyticsFilter? = nil) {
            self.id = id
            self.storageClassAnalysis = storageClassAnalysis
            self.filter = filter
        }
    }
}

extension Amazon.S3.AnalyticsConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    id: try XML.Member("Id", String.markup).required(in: xml),
                    storageClassAnalysis: try XML.Member("StorageClassAnalysis", Amazon.S3.StorageClassAnalysis.markup).required(in: xml),
                    filter: try XML.Member("Filter", Amazon.S3.AnalyticsFilter.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Id", String.markup).write(value.id, into: &xml)
                try XML.Member("Filter", Amazon.S3.AnalyticsFilter.markup).write(value.filter, into: &xml)
                try XML.Member("StorageClassAnalysis", Amazon.S3.StorageClassAnalysis.markup).write(value.storageClassAnalysis, into: &xml)
            }
        )
    }
}
