public import XML

extension Amazon.S3 {
    public struct ListMultipartUploadsOutput: Hashable, Sendable, XML.Coded {
        public var bucket: String?
        public var keyMarker: String?
        public var uploadIdMarker: String?
        public var nextKeyMarker: String?
        public var prefix: String?
        public var delimiter: String?
        public var nextUploadIdMarker: String?
        public var maxUploads: Int32?
        public var isTruncated: Bool?
        public var uploads: [Amazon.S3.MultipartUpload]?
        public var commonPrefixes: [Amazon.S3.CommonPrefix]?
        public var encodingType: String?

        public init(
            bucket: String? = nil,
            keyMarker: String? = nil,
            uploadIdMarker: String? = nil,
            nextKeyMarker: String? = nil,
            prefix: String? = nil,
            delimiter: String? = nil,
            nextUploadIdMarker: String? = nil,
            maxUploads: Int32? = nil,
            isTruncated: Bool? = nil,
            uploads: [Amazon.S3.MultipartUpload]? = nil,
            commonPrefixes: [Amazon.S3.CommonPrefix]? = nil,
            encodingType: String? = nil
        ) {
            self.bucket = bucket
            self.keyMarker = keyMarker
            self.uploadIdMarker = uploadIdMarker
            self.nextKeyMarker = nextKeyMarker
            self.prefix = prefix
            self.delimiter = delimiter
            self.nextUploadIdMarker = nextUploadIdMarker
            self.maxUploads = maxUploads
            self.isTruncated = isTruncated
            self.uploads = uploads
            self.commonPrefixes = commonPrefixes
            self.encodingType = encodingType
        }
    }
}

extension Amazon.S3.ListMultipartUploadsOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    bucket: try XML.Member("Bucket", String.markup).optional(in: xml),
                    keyMarker: try XML.Member("KeyMarker", String.markup).optional(in: xml),
                    uploadIdMarker: try XML.Member("UploadIdMarker", String.markup).optional(in: xml),
                    nextKeyMarker: try XML.Member("NextKeyMarker", String.markup).optional(in: xml),
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    delimiter: try XML.Member("Delimiter", String.markup).optional(in: xml),
                    nextUploadIdMarker: try XML.Member("NextUploadIdMarker", String.markup).optional(in: xml),
                    maxUploads: try XML.Member("MaxUploads", Int32.markup).optional(in: xml),
                    isTruncated: try XML.Member("IsTruncated", Bool.markup).optional(in: xml),
                    uploads: try XML.Member(each: "Upload", Amazon.S3.MultipartUpload.markup).optional(in: xml),
                    commonPrefixes: try XML.Member(each: "CommonPrefixes", Amazon.S3.CommonPrefix.markup).optional(in: xml),
                    encodingType: try XML.Member("EncodingType", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Bucket", String.markup).write(value.bucket, into: &xml)
                try XML.Member("KeyMarker", String.markup).write(value.keyMarker, into: &xml)
                try XML.Member("UploadIdMarker", String.markup).write(value.uploadIdMarker, into: &xml)
                try XML.Member("NextKeyMarker", String.markup).write(value.nextKeyMarker, into: &xml)
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Delimiter", String.markup).write(value.delimiter, into: &xml)
                try XML.Member("NextUploadIdMarker", String.markup).write(value.nextUploadIdMarker, into: &xml)
                try XML.Member("MaxUploads", Int32.markup).write(value.maxUploads, into: &xml)
                try XML.Member("IsTruncated", Bool.markup).write(value.isTruncated, into: &xml)
                try XML.Member(each: "Upload", Amazon.S3.MultipartUpload.markup).write(value.uploads, into: &xml)
                try XML.Member(each: "CommonPrefixes", Amazon.S3.CommonPrefix.markup).write(value.commonPrefixes, into: &xml)
                try XML.Member("EncodingType", String.markup).write(value.encodingType, into: &xml)
            }
        )
    }
}
