public import XML

extension Amazon.S3 {
    public struct GetObjectTaggingOutput: Hashable, Sendable, XML.Coded {
        public var tagSet: [Amazon.S3.Tag]

        public init(tagSet: [Amazon.S3.Tag]) {
            self.tagSet = tagSet
        }
    }
}

extension Amazon.S3.GetObjectTaggingOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    tagSet: try XML.Member("TagSet", XML.Coder.list("Tag", Amazon.S3.Tag.markup)).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("TagSet", XML.Coder.list("Tag", Amazon.S3.Tag.markup)).write(value.tagSet, into: &xml)
            }
        )
    }
}
