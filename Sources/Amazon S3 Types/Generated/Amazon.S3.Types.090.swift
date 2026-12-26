public import XML

extension Amazon.S3 {
    public struct ErrorDetails: Hashable, Sendable, XML.Coded {
        public var errorCode: String?
        public var errorMessage: String?

        public init(errorCode: String? = nil, errorMessage: String? = nil) {
            self.errorCode = errorCode
            self.errorMessage = errorMessage
        }
    }
}

extension Amazon.S3.ErrorDetails {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    errorCode: try XML.Member("ErrorCode", String.markup).optional(in: xml),
                    errorMessage: try XML.Member("ErrorMessage", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ErrorCode", String.markup).write(value.errorCode, into: &xml)
                try XML.Member("ErrorMessage", String.markup).write(value.errorMessage, into: &xml)
            }
        )
    }
}
