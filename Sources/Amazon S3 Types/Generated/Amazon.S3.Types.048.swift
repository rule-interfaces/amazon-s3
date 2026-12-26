public import XML

extension Amazon.S3 {
    public struct GetBucketLoggingOutput: Hashable, Sendable, XML.Coded {
        public var loggingEnabled: Amazon.S3.LoggingEnabled?

        public init(loggingEnabled: Amazon.S3.LoggingEnabled? = nil) {
            self.loggingEnabled = loggingEnabled
        }
    }
}

extension Amazon.S3.GetBucketLoggingOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    loggingEnabled: try XML.Member("LoggingEnabled", Amazon.S3.LoggingEnabled.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("LoggingEnabled", Amazon.S3.LoggingEnabled.markup).write(value.loggingEnabled, into: &xml)
            }
        )
    }
}
