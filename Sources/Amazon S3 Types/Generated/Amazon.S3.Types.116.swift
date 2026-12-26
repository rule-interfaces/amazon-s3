public import XML

extension Amazon.S3 {
    public struct ObjectLockRule: Hashable, Sendable, XML.Coded {
        public var defaultRetention: Amazon.S3.DefaultRetention?

        public init(defaultRetention: Amazon.S3.DefaultRetention? = nil) {
            self.defaultRetention = defaultRetention
        }
    }
}

extension Amazon.S3.ObjectLockRule {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    defaultRetention: try XML.Member("DefaultRetention", Amazon.S3.DefaultRetention.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("DefaultRetention", Amazon.S3.DefaultRetention.markup).write(value.defaultRetention, into: &xml)
            }
        )
    }
}
