public import XML

extension Amazon.S3 {
    public struct ServerSideEncryptionRule: Hashable, Sendable, XML.Coded {
        public var applyServerSideEncryptionByDefault: Amazon.S3.ServerSideEncryptionByDefault?
        public var bucketKeyEnabled: Bool?
        public var blockedEncryptionTypes: Amazon.S3.BlockedEncryptionTypes?

        public init(
            applyServerSideEncryptionByDefault: Amazon.S3.ServerSideEncryptionByDefault? = nil,
            bucketKeyEnabled: Bool? = nil,
            blockedEncryptionTypes: Amazon.S3.BlockedEncryptionTypes? = nil
        ) {
            self.applyServerSideEncryptionByDefault = applyServerSideEncryptionByDefault
            self.bucketKeyEnabled = bucketKeyEnabled
            self.blockedEncryptionTypes = blockedEncryptionTypes
        }
    }
}

extension Amazon.S3.ServerSideEncryptionRule {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    applyServerSideEncryptionByDefault: try XML.Member("ApplyServerSideEncryptionByDefault", Amazon.S3.ServerSideEncryptionByDefault.markup).optional(in: xml),
                    bucketKeyEnabled: try XML.Member("BucketKeyEnabled", Bool.markup).optional(in: xml),
                    blockedEncryptionTypes: try XML.Member("BlockedEncryptionTypes", Amazon.S3.BlockedEncryptionTypes.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ApplyServerSideEncryptionByDefault", Amazon.S3.ServerSideEncryptionByDefault.markup).write(value.applyServerSideEncryptionByDefault, into: &xml)
                try XML.Member("BucketKeyEnabled", Bool.markup).write(value.bucketKeyEnabled, into: &xml)
                try XML.Member("BlockedEncryptionTypes", Amazon.S3.BlockedEncryptionTypes.markup).write(value.blockedEncryptionTypes, into: &xml)
            }
        )
    }
}
