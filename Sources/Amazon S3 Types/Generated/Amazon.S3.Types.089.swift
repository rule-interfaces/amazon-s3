public import XML

extension Amazon.S3 {
    public struct MetadataTableConfigurationResult: Hashable, Sendable, XML.Coded {
        public var s3TablesDestinationResult: Amazon.S3.S3TablesDestinationResult

        public init(s3TablesDestinationResult: Amazon.S3.S3TablesDestinationResult) {
            self.s3TablesDestinationResult = s3TablesDestinationResult
        }
    }
}

extension Amazon.S3.MetadataTableConfigurationResult {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    s3TablesDestinationResult: try XML.Member("S3TablesDestinationResult", Amazon.S3.S3TablesDestinationResult.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("S3TablesDestinationResult", Amazon.S3.S3TablesDestinationResult.markup).write(value.s3TablesDestinationResult, into: &xml)
            }
        )
    }
}
