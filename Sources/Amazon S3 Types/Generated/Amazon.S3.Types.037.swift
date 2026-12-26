public import XML

extension Amazon.S3 {
    public struct ObjectIdentifier: Hashable, Sendable, XML.Coded {
        public var key: String
        public var versionId: String?
        public var eTag: String?
        public var lastModifiedTime: String?
        public var size: Int64?

        public init(key: String, versionId: String? = nil, eTag: String? = nil, lastModifiedTime: String? = nil, size: Int64? = nil) {
            self.key = key
            self.versionId = versionId
            self.eTag = eTag
            self.lastModifiedTime = lastModifiedTime
            self.size = size
        }
    }
}

extension Amazon.S3.ObjectIdentifier {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    key: try XML.Member("Key", String.markup).required(in: xml),
                    versionId: try XML.Member("VersionId", String.markup).optional(in: xml),
                    eTag: try XML.Member("ETag", String.markup).optional(in: xml),
                    lastModifiedTime: try XML.Member("LastModifiedTime", String.markup).optional(in: xml),
                    size: try XML.Member("Size", Int64.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Key", String.markup).write(value.key, into: &xml)
                try XML.Member("VersionId", String.markup).write(value.versionId, into: &xml)
                try XML.Member("ETag", String.markup).write(value.eTag, into: &xml)
                try XML.Member("LastModifiedTime", String.markup).write(value.lastModifiedTime, into: &xml)
                try XML.Member("Size", Int64.markup).write(value.size, into: &xml)
            }
        )
    }
}
