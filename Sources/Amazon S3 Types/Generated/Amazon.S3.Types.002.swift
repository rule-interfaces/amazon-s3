public import XML

extension Amazon.S3 {
    public struct GetBucketMetadataConfigurationResult: Hashable, Sendable, XML.Coded {
        public var metadataConfigurationResult: Amazon.S3.MetadataConfigurationResult

        public init(metadataConfigurationResult: Amazon.S3.MetadataConfigurationResult) {
            self.metadataConfigurationResult = metadataConfigurationResult
        }
    }
}

extension Amazon.S3.GetBucketMetadataConfigurationResult {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    metadataConfigurationResult: try XML.Member("MetadataConfigurationResult", Amazon.S3.MetadataConfigurationResult.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("MetadataConfigurationResult", Amazon.S3.MetadataConfigurationResult.markup).write(value.metadataConfigurationResult, into: &xml)
            }
        )
    }
}
