public import XML

extension Amazon.S3 {
    public struct OutputLocation: Hashable, Sendable, XML.Coded {
        public var s3: Amazon.S3.S3Location?

        public init(s3: Amazon.S3.S3Location? = nil) {
            self.s3 = s3
        }
    }
}

extension Amazon.S3.OutputLocation {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    s3: try XML.Member("S3", Amazon.S3.S3Location.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("S3", Amazon.S3.S3Location.markup).write(value.s3, into: &xml)
            }
        )
    }
}
