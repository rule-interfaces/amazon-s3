public import XML

extension Amazon.S3 {
    public struct GetBucketVersioningOutput: Hashable, Sendable, XML.Coded {
        public var status: Amazon.S3.GetBucketVersioningOutput.Status?
        public var mfaDelete: Amazon.S3.GetBucketVersioningOutput.MFADelete?

        public init(status: Amazon.S3.GetBucketVersioningOutput.Status? = nil, mfaDelete: Amazon.S3.GetBucketVersioningOutput.MFADelete? = nil) {
            self.status = status
            self.mfaDelete = mfaDelete
        }
    }
}

extension Amazon.S3.GetBucketVersioningOutput.Status {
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

extension Amazon.S3.GetBucketVersioningOutput.MFADelete {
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

extension Amazon.S3.GetBucketVersioningOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    status: try XML.Member("Status", Amazon.S3.GetBucketVersioningOutput.Status.markup).optional(in: xml),
                    mfaDelete: try XML.Member("MfaDelete", Amazon.S3.GetBucketVersioningOutput.MFADelete.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Status", Amazon.S3.GetBucketVersioningOutput.Status.markup).write(value.status, into: &xml)
                try XML.Member("MfaDelete", Amazon.S3.GetBucketVersioningOutput.MFADelete.markup).write(value.mfaDelete, into: &xml)
            }
        )
    }
}

extension Amazon.S3.GetBucketVersioningOutput {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case suspended
        case other(String)
    }
}

extension Amazon.S3.GetBucketVersioningOutput {
    public enum MFADelete: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
