public import XML

extension Amazon.S3 {
    public struct ReplicationTime: Hashable, Sendable, XML.Coded {
        public var status: Amazon.S3.ReplicationTime.Status
        public var time: Amazon.S3.ReplicationTimeValue

        public init(status: Amazon.S3.ReplicationTime.Status, time: Amazon.S3.ReplicationTimeValue) {
            self.status = status
            self.time = time
        }
    }
}

extension Amazon.S3.ReplicationTime.Status {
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

extension Amazon.S3.ReplicationTime {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    status: try XML.Member("Status", Amazon.S3.ReplicationTime.Status.markup).required(in: xml),
                    time: try XML.Member("Time", Amazon.S3.ReplicationTimeValue.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Status", Amazon.S3.ReplicationTime.Status.markup).write(value.status, into: &xml)
                try XML.Member("Time", Amazon.S3.ReplicationTimeValue.markup).write(value.time, into: &xml)
            }
        )
    }
}

extension Amazon.S3.ReplicationTime {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
