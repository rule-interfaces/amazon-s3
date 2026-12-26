public import XML

extension Amazon.S3.Failure {
    @frozen public struct Reason: Hashable, Sendable {
        public let code: String
        public let message: String?
        public let request: String?

        public init(code: String, message: String? = nil, request: String? = nil) {
            self.code = code
            self.message = message
            self.request = request
        }
    }
}

extension Amazon.S3.Failure.Reason: XML.Coded {
    public static var markup: XML.Coder<Self> {
        let code = XML.Member("Code", String.markup)
        let message = XML.Member("Message", String.markup)
        let request = XML.Member("RequestId", String.markup)
        return .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(code: try code.required(in: xml), message: try message.optional(in: xml), request: try request.optional(in: xml))
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try code.write(value.code, into: &xml)
                try message.write(value.message, into: &xml)
                try request.write(value.request, into: &xml)
            }
        )
    }
}
