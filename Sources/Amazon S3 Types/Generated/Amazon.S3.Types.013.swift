public import XML

extension Amazon.S3 {
    public struct CORSRule: Hashable, Sendable, XML.Coded {
        public var allowedMethods: [String]
        public var allowedOrigins: [String]
        public var id: String?
        public var allowedHeaders: [String]?
        public var exposeHeaders: [String]?
        public var maxAgeSeconds: Int32?

        public init(allowedMethods: [String], allowedOrigins: [String], id: String? = nil, allowedHeaders: [String]? = nil, exposeHeaders: [String]? = nil, maxAgeSeconds: Int32? = nil) {
            self.allowedMethods = allowedMethods
            self.allowedOrigins = allowedOrigins
            self.id = id
            self.allowedHeaders = allowedHeaders
            self.exposeHeaders = exposeHeaders
            self.maxAgeSeconds = maxAgeSeconds
        }
    }
}

extension Amazon.S3.CORSRule {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    allowedMethods: try XML.Member(each: "AllowedMethod", String.markup).required(in: xml),
                    allowedOrigins: try XML.Member(each: "AllowedOrigin", String.markup).required(in: xml),
                    id: try XML.Member("ID", String.markup).optional(in: xml),
                    allowedHeaders: try XML.Member(each: "AllowedHeader", String.markup).optional(in: xml),
                    exposeHeaders: try XML.Member(each: "ExposeHeader", String.markup).optional(in: xml),
                    maxAgeSeconds: try XML.Member("MaxAgeSeconds", Int32.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ID", String.markup).write(value.id, into: &xml)
                try XML.Member(each: "AllowedHeader", String.markup).write(value.allowedHeaders, into: &xml)
                try XML.Member(each: "AllowedMethod", String.markup).write(value.allowedMethods, into: &xml)
                try XML.Member(each: "AllowedOrigin", String.markup).write(value.allowedOrigins, into: &xml)
                try XML.Member(each: "ExposeHeader", String.markup).write(value.exposeHeaders, into: &xml)
                try XML.Member("MaxAgeSeconds", Int32.markup).write(value.maxAgeSeconds, into: &xml)
            }
        )
    }
}
