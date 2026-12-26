public import XML

extension Amazon.S3 {
    public struct Condition: Hashable, Sendable, XML.Coded {
        public var httpErrorCodeReturnedEquals: String?
        public var keyPrefixEquals: String?

        public init(httpErrorCodeReturnedEquals: String? = nil, keyPrefixEquals: String? = nil) {
            self.httpErrorCodeReturnedEquals = httpErrorCodeReturnedEquals
            self.keyPrefixEquals = keyPrefixEquals
        }
    }
}

extension Amazon.S3.Condition {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    httpErrorCodeReturnedEquals: try XML.Member("HttpErrorCodeReturnedEquals", String.markup).optional(in: xml),
                    keyPrefixEquals: try XML.Member("KeyPrefixEquals", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("HttpErrorCodeReturnedEquals", String.markup).write(value.httpErrorCodeReturnedEquals, into: &xml)
                try XML.Member("KeyPrefixEquals", String.markup).write(value.keyPrefixEquals, into: &xml)
            }
        )
    }
}
