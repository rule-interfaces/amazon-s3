public import XML

extension Amazon.S3 {
    public struct CompletedMultipartUpload: Hashable, Sendable, XML.Coded {
        public var parts: [Amazon.S3.CompletedPart]?

        public init(parts: [Amazon.S3.CompletedPart]? = nil) {
            self.parts = parts
        }
    }
}

extension Amazon.S3.CompletedMultipartUpload {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    parts: try XML.Member(each: "Part", Amazon.S3.CompletedPart.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "Part", Amazon.S3.CompletedPart.markup).write(value.parts, into: &xml)
            }
        )
    }
}
