public import XML

extension Amazon.S3 {
    public struct DefaultRetention: Hashable, Sendable, XML.Coded {
        public var mode: Amazon.S3.DefaultRetention.Mode?
        public var days: Int32?
        public var years: Int32?
        public var defaultEventHold: Amazon.S3.EventHoldDuration?

        public init(mode: Amazon.S3.DefaultRetention.Mode? = nil, days: Int32? = nil, years: Int32? = nil, defaultEventHold: Amazon.S3.EventHoldDuration? = nil) {
            self.mode = mode
            self.days = days
            self.years = years
            self.defaultEventHold = defaultEventHold
        }
    }
}

extension Amazon.S3.DefaultRetention.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOVERNANCE": .governance
            case "COMPLIANCE": .compliance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .governance: "GOVERNANCE"
        case .compliance: "COMPLIANCE"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.DefaultRetention {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    mode: try XML.Member("Mode", Amazon.S3.DefaultRetention.Mode.markup).optional(in: xml),
                    days: try XML.Member("Days", Int32.markup).optional(in: xml),
                    years: try XML.Member("Years", Int32.markup).optional(in: xml),
                    defaultEventHold: try XML.Member("DefaultEventHold", Amazon.S3.EventHoldDuration.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Mode", Amazon.S3.DefaultRetention.Mode.markup).write(value.mode, into: &xml)
                try XML.Member("Days", Int32.markup).write(value.days, into: &xml)
                try XML.Member("Years", Int32.markup).write(value.years, into: &xml)
                try XML.Member("DefaultEventHold", Amazon.S3.EventHoldDuration.markup).write(value.defaultEventHold, into: &xml)
            }
        )
    }
}

extension Amazon.S3.DefaultRetention {
    public enum Mode: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case governance
        case compliance
        case other(String)
    }
}
