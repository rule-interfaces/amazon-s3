public import XML

extension Amazon.S3 {
    public struct ListDirectoryBucketsOutput: Hashable, Sendable, XML.Coded {
        public var buckets: [Amazon.S3.Bucket]?
        public var continuationToken: String?

        public init(buckets: [Amazon.S3.Bucket]? = nil, continuationToken: String? = nil) {
            self.buckets = buckets
            self.continuationToken = continuationToken
        }
    }
}

extension Amazon.S3.ListDirectoryBucketsOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    buckets: try XML.Member("Buckets", XML.Coder.list("Bucket", Amazon.S3.Bucket.markup)).optional(in: xml),
                    continuationToken: try XML.Member("ContinuationToken", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Buckets", XML.Coder.list("Bucket", Amazon.S3.Bucket.markup)).write(value.buckets, into: &xml)
                try XML.Member("ContinuationToken", String.markup).write(value.continuationToken, into: &xml)
            }
        )
    }
}
