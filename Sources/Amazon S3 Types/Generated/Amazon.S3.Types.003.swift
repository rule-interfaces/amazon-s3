public import XML

extension Amazon.S3 {
    public struct JournalTableConfiguration: Hashable, Sendable, XML.Coded {
        public var recordExpiration: Amazon.S3.RecordExpiration
        public var encryptionConfiguration: Amazon.S3.MetadataTableEncryptionConfiguration?

        public init(recordExpiration: Amazon.S3.RecordExpiration, encryptionConfiguration: Amazon.S3.MetadataTableEncryptionConfiguration? = nil) {
            self.recordExpiration = recordExpiration
            self.encryptionConfiguration = encryptionConfiguration
        }
    }
}

extension Amazon.S3.JournalTableConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    recordExpiration: try XML.Member("RecordExpiration", Amazon.S3.RecordExpiration.markup).required(in: xml),
                    encryptionConfiguration: try XML.Member("EncryptionConfiguration", Amazon.S3.MetadataTableEncryptionConfiguration.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("RecordExpiration", Amazon.S3.RecordExpiration.markup).write(value.recordExpiration, into: &xml)
                try XML.Member("EncryptionConfiguration", Amazon.S3.MetadataTableEncryptionConfiguration.markup).write(value.encryptionConfiguration, into: &xml)
            }
        )
    }
}
