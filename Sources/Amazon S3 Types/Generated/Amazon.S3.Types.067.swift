public import XML

extension Amazon.S3 {
    public struct ListBucketsOutput: Hashable, Sendable, XML.Coded {
        public var buckets: [Amazon.S3.Bucket]?
        public var owner: Amazon.S3.Owner?
        public var continuationToken: String?
        public var prefix: String?

        public init(buckets: [Amazon.S3.Bucket]? = nil, owner: Amazon.S3.Owner? = nil, continuationToken: String? = nil, prefix: String? = nil) {
            self.buckets = buckets
            self.owner = owner
            self.continuationToken = continuationToken
            self.prefix = prefix
        }
    }
}

extension Amazon.S3.ListBucketsOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    buckets: try XML.Member("Buckets", XML.Coder.list("Bucket", Amazon.S3.Bucket.markup)).optional(in: xml),
                    owner: try XML.Member("Owner", Amazon.S3.Owner.markup).optional(in: xml),
                    continuationToken: try XML.Member("ContinuationToken", String.markup).optional(in: xml),
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Buckets", XML.Coder.list("Bucket", Amazon.S3.Bucket.markup)).write(value.buckets, into: &xml)
                try XML.Member("Owner", Amazon.S3.Owner.markup).write(value.owner, into: &xml)
                try XML.Member("ContinuationToken", String.markup).write(value.continuationToken, into: &xml)
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
            }
        )
    }
}
