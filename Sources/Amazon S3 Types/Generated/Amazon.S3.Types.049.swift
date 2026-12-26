public import XML

extension Amazon.S3 {
    public struct LoggingEnabled: Hashable, Sendable, XML.Coded {
        public var targetBucket: String
        public var targetPrefix: String
        public var targetGrants: [Amazon.S3.TargetGrant]?
        public var targetObjectKeyFormat: Amazon.S3.TargetObjectKeyFormat?

        public init(targetBucket: String, targetPrefix: String, targetGrants: [Amazon.S3.TargetGrant]? = nil, targetObjectKeyFormat: Amazon.S3.TargetObjectKeyFormat? = nil) {
            self.targetBucket = targetBucket
            self.targetPrefix = targetPrefix
            self.targetGrants = targetGrants
            self.targetObjectKeyFormat = targetObjectKeyFormat
        }
    }
}

extension Amazon.S3.LoggingEnabled {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    targetBucket: try XML.Member("TargetBucket", String.markup).required(in: xml),
                    targetPrefix: try XML.Member("TargetPrefix", String.markup).required(in: xml),
                    targetGrants: try XML.Member("TargetGrants", XML.Coder.list("Grant", Amazon.S3.TargetGrant.markup)).optional(in: xml),
                    targetObjectKeyFormat: try XML.Member("TargetObjectKeyFormat", Amazon.S3.TargetObjectKeyFormat.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("TargetBucket", String.markup).write(value.targetBucket, into: &xml)
                try XML.Member("TargetGrants", XML.Coder.list("Grant", Amazon.S3.TargetGrant.markup)).write(value.targetGrants, into: &xml)
                try XML.Member("TargetPrefix", String.markup).write(value.targetPrefix, into: &xml)
                try XML.Member("TargetObjectKeyFormat", Amazon.S3.TargetObjectKeyFormat.markup).write(value.targetObjectKeyFormat, into: &xml)
            }
        )
    }
}
