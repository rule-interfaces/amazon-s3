public import XML

extension Amazon.S3 {
    public struct EncryptionConfiguration: Hashable, Sendable, XML.Coded {
        public var replicaKmsKeyId: String?
        public var useSourceMultiRegionKey: Amazon.S3.UseSourceMultiRegionKey?

        public init(replicaKmsKeyId: String? = nil, useSourceMultiRegionKey: Amazon.S3.UseSourceMultiRegionKey? = nil) {
            self.replicaKmsKeyId = replicaKmsKeyId
            self.useSourceMultiRegionKey = useSourceMultiRegionKey
        }
    }
}

extension Amazon.S3.EncryptionConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    replicaKmsKeyId: try XML.Member("ReplicaKmsKeyID", String.markup).optional(in: xml),
                    useSourceMultiRegionKey: try XML.Member("UseSourceMultiRegionKey", Amazon.S3.UseSourceMultiRegionKey.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ReplicaKmsKeyID", String.markup).write(value.replicaKmsKeyId, into: &xml)
                try XML.Member("UseSourceMultiRegionKey", Amazon.S3.UseSourceMultiRegionKey.markup).write(value.useSourceMultiRegionKey, into: &xml)
            }
        )
    }
}
