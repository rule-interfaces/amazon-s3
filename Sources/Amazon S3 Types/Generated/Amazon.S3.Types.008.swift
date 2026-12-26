public import XML

extension Amazon.S3 {
    public struct CreateMultipartUploadOutput: Hashable, Sendable, XML.Coded {
        public var bucket: String?
        public var key: String?
        public var uploadId: String?

        public init(bucket: String? = nil, key: String? = nil, uploadId: String? = nil) {
            self.bucket = bucket
            self.key = key
            self.uploadId = uploadId
        }
    }
}

extension Amazon.S3.CreateMultipartUploadOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    bucket: try XML.Member("Bucket", String.markup).optional(in: xml),
                    key: try XML.Member("Key", String.markup).optional(in: xml),
                    uploadId: try XML.Member("UploadId", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Bucket", String.markup).write(value.bucket, into: &xml)
                try XML.Member("Key", String.markup).write(value.key, into: &xml)
                try XML.Member("UploadId", String.markup).write(value.uploadId, into: &xml)
            }
        )
    }
}
