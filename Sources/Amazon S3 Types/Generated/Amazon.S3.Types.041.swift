public import XML

extension Amazon.S3 {
    public struct GetBucketAccelerateConfigurationOutput: Hashable, Sendable, XML.Coded {
        public var status: Amazon.S3.GetBucketAccelerateConfigurationOutput.Status?

        public init(status: Amazon.S3.GetBucketAccelerateConfigurationOutput.Status? = nil) {
            self.status = status
        }
    }
}

extension Amazon.S3.GetBucketAccelerateConfigurationOutput.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Enabled": .enabled
            case "Suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "Enabled"
        case .suspended: "Suspended"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.GetBucketAccelerateConfigurationOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    status: try XML.Member("Status", Amazon.S3.GetBucketAccelerateConfigurationOutput.Status.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Status", Amazon.S3.GetBucketAccelerateConfigurationOutput.Status.markup).write(value.status, into: &xml)
            }
        )
    }
}

extension Amazon.S3.GetBucketAccelerateConfigurationOutput {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case suspended
        case other(String)
    }
}
