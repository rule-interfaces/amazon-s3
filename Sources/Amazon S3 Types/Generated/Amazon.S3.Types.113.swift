public import XML

extension Amazon.S3 {
    public struct NotificationConfigurationFilter: Hashable, Sendable, XML.Coded {
        public var key: Amazon.S3.S3KeyFilter?

        public init(key: Amazon.S3.S3KeyFilter? = nil) {
            self.key = key
        }
    }
}

extension Amazon.S3.NotificationConfigurationFilter {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    key: try XML.Member("S3Key", Amazon.S3.S3KeyFilter.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("S3Key", Amazon.S3.S3KeyFilter.markup).write(value.key, into: &xml)
            }
        )
    }
}
