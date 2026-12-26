public import XML

extension Amazon.S3 {
    public struct ObjectLockLegalHold: Hashable, Sendable, XML.Coded {
        public var status: Amazon.S3.ObjectLockLegalHold.Status?

        public init(status: Amazon.S3.ObjectLockLegalHold.Status? = nil) {
            self.status = status
        }
    }
}

extension Amazon.S3.ObjectLockLegalHold.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ON": .on
            case "OFF": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "ON"
        case .off: "OFF"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.ObjectLockLegalHold {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    status: try XML.Member("Status", Amazon.S3.ObjectLockLegalHold.Status.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Status", Amazon.S3.ObjectLockLegalHold.Status.markup).write(value.status, into: &xml)
            }
        )
    }
}

extension Amazon.S3.ObjectLockLegalHold {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}
