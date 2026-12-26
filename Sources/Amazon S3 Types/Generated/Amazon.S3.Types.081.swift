public import XML

extension Amazon.S3 {
    public struct RecordExpiration: Hashable, Sendable, XML.Coded {
        public var expiration: Amazon.S3.RecordExpiration.Expiration
        public var days: Int32?

        public init(expiration: Amazon.S3.RecordExpiration.Expiration, days: Int32? = nil) {
            self.expiration = expiration
            self.days = days
        }
    }
}

extension Amazon.S3.RecordExpiration.Expiration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.RecordExpiration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    expiration: try XML.Member("Expiration", Amazon.S3.RecordExpiration.Expiration.markup).required(in: xml),
                    days: try XML.Member("Days", Int32.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Expiration", Amazon.S3.RecordExpiration.Expiration.markup).write(value.expiration, into: &xml)
                try XML.Member("Days", Int32.markup).write(value.days, into: &xml)
            }
        )
    }
}

extension Amazon.S3.RecordExpiration {
    public enum Expiration: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
