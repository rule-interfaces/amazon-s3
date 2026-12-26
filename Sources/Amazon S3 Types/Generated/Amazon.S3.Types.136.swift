public import XML

extension Amazon.S3 {
    public struct ProgressEvent: Hashable, Sendable, XML.Coded {
        public var details: Amazon.S3.Progress?

        public init(details: Amazon.S3.Progress? = nil) {
            self.details = details
        }
    }
}

extension Amazon.S3.ProgressEvent {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    details: try XML.Member(XML.Tag("Progress", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"), Amazon.S3.Progress.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(XML.Tag("Progress", namespace: "http://s3.amazonaws.com/doc/2006-03-01/"), Amazon.S3.Progress.markup).write(value.details, into: &xml)
            }
        )
    }
}
