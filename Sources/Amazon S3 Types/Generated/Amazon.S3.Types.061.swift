public import XML

extension Amazon.S3 {
    public struct ObjectLockConfiguration: Hashable, Sendable, XML.Coded {
        public var objectLockEnabled: String?
        public var rule: Amazon.S3.ObjectLockRule?

        public init(objectLockEnabled: String? = nil, rule: Amazon.S3.ObjectLockRule? = nil) {
            self.objectLockEnabled = objectLockEnabled
            self.rule = rule
        }
    }
}

extension Amazon.S3.ObjectLockConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    objectLockEnabled: try XML.Member("ObjectLockEnabled", String.markup).optional(in: xml),
                    rule: try XML.Member("Rule", Amazon.S3.ObjectLockRule.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ObjectLockEnabled", String.markup).write(value.objectLockEnabled, into: &xml)
                try XML.Member("Rule", Amazon.S3.ObjectLockRule.markup).write(value.rule, into: &xml)
            }
        )
    }
}
