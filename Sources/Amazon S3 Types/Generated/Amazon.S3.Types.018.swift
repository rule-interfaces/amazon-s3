public import XML

extension Amazon.S3 {
    public struct InventoryDestination: Hashable, Sendable, XML.Coded {
        public var s3BucketDestination: Amazon.S3.InventoryS3BucketDestination

        public init(s3BucketDestination: Amazon.S3.InventoryS3BucketDestination) {
            self.s3BucketDestination = s3BucketDestination
        }
    }
}

extension Amazon.S3.InventoryDestination {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    s3BucketDestination: try XML.Member("S3BucketDestination", Amazon.S3.InventoryS3BucketDestination.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("S3BucketDestination", Amazon.S3.InventoryS3BucketDestination.markup).write(value.s3BucketDestination, into: &xml)
            }
        )
    }
}
