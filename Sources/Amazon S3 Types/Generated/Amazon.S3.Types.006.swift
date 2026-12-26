public import XML

extension Amazon.S3 {
    public struct GetBucketMetadataTableConfigurationResult: Hashable, Sendable, XML.Coded {
        public var metadataTableConfigurationResult: Amazon.S3.MetadataTableConfigurationResult
        public var status: String
        public var error: Amazon.S3.ErrorDetails?

        public init(metadataTableConfigurationResult: Amazon.S3.MetadataTableConfigurationResult, status: String, error: Amazon.S3.ErrorDetails? = nil) {
            self.metadataTableConfigurationResult = metadataTableConfigurationResult
            self.status = status
            self.error = error
        }
    }
}

extension Amazon.S3.GetBucketMetadataTableConfigurationResult {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    metadataTableConfigurationResult: try XML.Member("MetadataTableConfigurationResult", Amazon.S3.MetadataTableConfigurationResult.markup).required(in: xml),
                    status: try XML.Member("Status", String.markup).required(in: xml),
                    error: try XML.Member("Error", Amazon.S3.ErrorDetails.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("MetadataTableConfigurationResult", Amazon.S3.MetadataTableConfigurationResult.markup).write(value.metadataTableConfigurationResult, into: &xml)
                try XML.Member("Status", String.markup).write(value.status, into: &xml)
                try XML.Member("Error", Amazon.S3.ErrorDetails.markup).write(value.error, into: &xml)
            }
        )
    }
}
