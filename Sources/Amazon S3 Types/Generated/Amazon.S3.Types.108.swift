public import XML

extension Amazon.S3 {
    public struct Error: Hashable, Sendable, XML.Coded {
        public var key: String?
        public var versionId: String?
        public var code: String?
        public var message: String?

        public init(key: String? = nil, versionId: String? = nil, code: String? = nil, message: String? = nil) {
            self.key = key
            self.versionId = versionId
            self.code = code
            self.message = message
        }
    }
}

extension Amazon.S3.Error {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    key: try XML.Member("Key", String.markup).optional(in: xml),
                    versionId: try XML.Member("VersionId", String.markup).optional(in: xml),
                    code: try XML.Member("Code", String.markup).optional(in: xml),
                    message: try XML.Member("Message", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Key", String.markup).write(value.key, into: &xml)
                try XML.Member("VersionId", String.markup).write(value.versionId, into: &xml)
                try XML.Member("Code", String.markup).write(value.code, into: &xml)
                try XML.Member("Message", String.markup).write(value.message, into: &xml)
            }
        )
    }
}
