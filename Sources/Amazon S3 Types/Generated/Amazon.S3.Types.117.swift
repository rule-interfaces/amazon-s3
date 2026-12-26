public import XML

extension Amazon.S3 {
    public struct EventHoldDuration: Hashable, Sendable, XML.Coded {
        public var days: Int32?
        public var years: Int32?

        public init(days: Int32? = nil, years: Int32? = nil) {
            self.days = days
            self.years = years
        }
    }
}

extension Amazon.S3.EventHoldDuration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    days: try XML.Member("Days", Int32.markup).optional(in: xml),
                    years: try XML.Member("Years", Int32.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Days", Int32.markup).write(value.days, into: &xml)
                try XML.Member("Years", Int32.markup).write(value.years, into: &xml)
            }
        )
    }
}
