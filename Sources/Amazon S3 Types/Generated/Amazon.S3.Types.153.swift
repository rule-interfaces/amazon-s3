public import XML

extension Amazon.S3 {
    public struct AbortIncompleteMultipartUpload: Hashable, Sendable, XML.Coded {
        public var daysAfterInitiation: Int32?

        public init(daysAfterInitiation: Int32? = nil) {
            self.daysAfterInitiation = daysAfterInitiation
        }
    }
}

extension Amazon.S3.AbortIncompleteMultipartUpload {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    daysAfterInitiation: try XML.Member("DaysAfterInitiation", Int32.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("DaysAfterInitiation", Int32.markup).write(value.daysAfterInitiation, into: &xml)
            }
        )
    }
}
