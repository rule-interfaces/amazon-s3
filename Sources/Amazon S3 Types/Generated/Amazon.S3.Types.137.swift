public import XML

extension Amazon.S3 {
    public struct SSEKMSEncryption: Hashable, Sendable, XML.Coded {
        public var kmsKeyArn: String
        public var bucketKeyEnabled: Bool?

        public init(kmsKeyArn: String, bucketKeyEnabled: Bool? = nil) {
            self.kmsKeyArn = kmsKeyArn
            self.bucketKeyEnabled = bucketKeyEnabled
        }
    }
}

extension Amazon.S3.SSEKMSEncryption {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    kmsKeyArn: try XML.Member("KMSKeyArn", String.markup).required(in: xml),
                    bucketKeyEnabled: try XML.Member("BucketKeyEnabled", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("KMSKeyArn", String.markup).write(value.kmsKeyArn, into: &xml)
                try XML.Member("BucketKeyEnabled", Bool.markup).write(value.bucketKeyEnabled, into: &xml)
            }
        )
    }
}

extension Amazon.S3.SSEKMSEncryption: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "kmsKeyArn": "hidden",
                "bucketKeyEnabled": bucketKeyEnabled as Any,
            ],
            displayStyle: .struct
        )
    }
}
