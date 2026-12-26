public import XML

extension Amazon.S3 {
    public struct Metrics: Hashable, Sendable, XML.Coded {
        public var status: Amazon.S3.Metrics.Status
        public var eventThreshold: Amazon.S3.ReplicationTimeValue?

        public init(status: Amazon.S3.Metrics.Status, eventThreshold: Amazon.S3.ReplicationTimeValue? = nil) {
            self.status = status
            self.eventThreshold = eventThreshold
        }
    }
}

extension Amazon.S3.Metrics.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Enabled": .enabled
            case "Disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "Enabled"
        case .disabled: "Disabled"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.Metrics {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    status: try XML.Member("Status", Amazon.S3.Metrics.Status.markup).required(in: xml),
                    eventThreshold: try XML.Member("EventThreshold", Amazon.S3.ReplicationTimeValue.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Status", Amazon.S3.Metrics.Status.markup).write(value.status, into: &xml)
                try XML.Member("EventThreshold", Amazon.S3.ReplicationTimeValue.markup).write(value.eventThreshold, into: &xml)
            }
        )
    }
}

extension Amazon.S3.Metrics {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
