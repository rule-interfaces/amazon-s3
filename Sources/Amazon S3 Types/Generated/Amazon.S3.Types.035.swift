public import XML

extension Amazon.S3 {
    public struct PutObjectAnnotationOutput: Hashable, Sendable, XML.Coded {
        public var key: String?
        public var annotationName: String?

        public init(key: String? = nil, annotationName: String? = nil) {
            self.key = key
            self.annotationName = annotationName
        }
    }
}

extension Amazon.S3.PutObjectAnnotationOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    key: try XML.Member("Key", String.markup).optional(in: xml),
                    annotationName: try XML.Member("AnnotationName", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Key", String.markup).write(value.key, into: &xml)
                try XML.Member("AnnotationName", String.markup).write(value.annotationName, into: &xml)
            }
        )
    }
}
