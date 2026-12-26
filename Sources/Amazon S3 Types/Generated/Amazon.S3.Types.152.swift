public import XML

extension Amazon.S3 {
    public struct NoncurrentVersionExpiration: Hashable, Sendable, XML.Coded {
        public var noncurrentDays: Int32?
        public var newerNoncurrentVersions: Int32?

        public init(noncurrentDays: Int32? = nil, newerNoncurrentVersions: Int32? = nil) {
            self.noncurrentDays = noncurrentDays
            self.newerNoncurrentVersions = newerNoncurrentVersions
        }
    }
}

extension Amazon.S3.NoncurrentVersionExpiration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    noncurrentDays: try XML.Member("NoncurrentDays", Int32.markup).optional(in: xml),
                    newerNoncurrentVersions: try XML.Member("NewerNoncurrentVersions", Int32.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("NoncurrentDays", Int32.markup).write(value.noncurrentDays, into: &xml)
                try XML.Member("NewerNoncurrentVersions", Int32.markup).write(value.newerNoncurrentVersions, into: &xml)
            }
        )
    }
}
