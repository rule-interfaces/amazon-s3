public import XML

extension Amazon.S3 {
    public struct ListObjectsV2Output: Hashable, Sendable, XML.Coded {
        public var isTruncated: Bool?
        public var contents: [Amazon.S3.Object]?
        public var name: String?
        public var prefix: String?
        public var delimiter: String?
        public var maxKeys: Int32?
        public var commonPrefixes: [Amazon.S3.CommonPrefix]?
        public var encodingType: String?
        public var keyCount: Int32?
        public var continuationToken: String?
        public var nextContinuationToken: String?
        public var startAfter: String?

        public init(
            isTruncated: Bool? = nil,
            contents: [Amazon.S3.Object]? = nil,
            name: String? = nil,
            prefix: String? = nil,
            delimiter: String? = nil,
            maxKeys: Int32? = nil,
            commonPrefixes: [Amazon.S3.CommonPrefix]? = nil,
            encodingType: String? = nil,
            keyCount: Int32? = nil,
            continuationToken: String? = nil,
            nextContinuationToken: String? = nil,
            startAfter: String? = nil
        ) {
            self.isTruncated = isTruncated
            self.contents = contents
            self.name = name
            self.prefix = prefix
            self.delimiter = delimiter
            self.maxKeys = maxKeys
            self.commonPrefixes = commonPrefixes
            self.encodingType = encodingType
            self.keyCount = keyCount
            self.continuationToken = continuationToken
            self.nextContinuationToken = nextContinuationToken
            self.startAfter = startAfter
        }
    }
}

extension Amazon.S3.ListObjectsV2Output {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    isTruncated: try XML.Member("IsTruncated", Bool.markup).optional(in: xml),
                    contents: try XML.Member(each: "Contents", Amazon.S3.Object.markup).optional(in: xml),
                    name: try XML.Member("Name", String.markup).optional(in: xml),
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    delimiter: try XML.Member("Delimiter", String.markup).optional(in: xml),
                    maxKeys: try XML.Member("MaxKeys", Int32.markup).optional(in: xml),
                    commonPrefixes: try XML.Member(each: "CommonPrefixes", Amazon.S3.CommonPrefix.markup).optional(in: xml),
                    encodingType: try XML.Member("EncodingType", String.markup).optional(in: xml),
                    keyCount: try XML.Member("KeyCount", Int32.markup).optional(in: xml),
                    continuationToken: try XML.Member("ContinuationToken", String.markup).optional(in: xml),
                    nextContinuationToken: try XML.Member("NextContinuationToken", String.markup).optional(in: xml),
                    startAfter: try XML.Member("StartAfter", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("IsTruncated", Bool.markup).write(value.isTruncated, into: &xml)
                try XML.Member(each: "Contents", Amazon.S3.Object.markup).write(value.contents, into: &xml)
                try XML.Member("Name", String.markup).write(value.name, into: &xml)
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Delimiter", String.markup).write(value.delimiter, into: &xml)
                try XML.Member("MaxKeys", Int32.markup).write(value.maxKeys, into: &xml)
                try XML.Member(each: "CommonPrefixes", Amazon.S3.CommonPrefix.markup).write(value.commonPrefixes, into: &xml)
                try XML.Member("EncodingType", String.markup).write(value.encodingType, into: &xml)
                try XML.Member("KeyCount", Int32.markup).write(value.keyCount, into: &xml)
                try XML.Member("ContinuationToken", String.markup).write(value.continuationToken, into: &xml)
                try XML.Member("NextContinuationToken", String.markup).write(value.nextContinuationToken, into: &xml)
                try XML.Member("StartAfter", String.markup).write(value.startAfter, into: &xml)
            }
        )
    }
}
