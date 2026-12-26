public import XML

extension Amazon.S3 {
    public struct AnalyticsS3BucketDestination: Hashable, Sendable, XML.Coded {
        public let format: Amazon.S3.AnalyticsS3BucketDestination.Format
        public var bucket: String
        public var bucketAccountId: String?
        public var prefix: String?

        public init(bucket: String, bucketAccountId: String? = nil, prefix: String? = nil) {
            self.bucket = bucket
            self.bucketAccountId = bucketAccountId
            self.prefix = prefix
            self.format = .csv
        }

        private init(format: Amazon.S3.AnalyticsS3BucketDestination.Format, bucket: String, bucketAccountId: String?, prefix: String?) {
            self.format = format
            self.bucket = bucket
            self.bucketAccountId = bucketAccountId
            self.prefix = prefix
        }
    }
}

extension Amazon.S3.AnalyticsS3BucketDestination.Format {
    public var description: String { rawValue }
}

extension Amazon.S3.AnalyticsS3BucketDestination {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    format: try XML.Member("Format", Amazon.S3.AnalyticsS3BucketDestination.Format.markup).required(in: xml),
                    bucket: try XML.Member("Bucket", String.markup).required(in: xml),
                    bucketAccountId: try XML.Member("BucketAccountId", String.markup).optional(in: xml),
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Format", Amazon.S3.AnalyticsS3BucketDestination.Format.markup).write(value.format, into: &xml)
                try XML.Member("BucketAccountId", String.markup).write(value.bucketAccountId, into: &xml)
                try XML.Member("Bucket", String.markup).write(value.bucket, into: &xml)
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
            }
        )
    }
}

extension Amazon.S3.AnalyticsS3BucketDestination {
    public enum Format: String, Hashable, Sendable, XML.Coded, CustomStringConvertible {
        case csv = "CSV"
    }
}
