public import XML

extension Amazon.S3 {
    public struct LifecycleRule: Hashable, Sendable, XML.Coded {
        public var status: Amazon.S3.LifecycleRule.Status
        public var expiration: Amazon.S3.LifecycleExpiration?
        public var id: String?
        public var prefix: String?
        public var filter: Amazon.S3.LifecycleRuleFilter?
        public var transitions: [Amazon.S3.Transition]?
        public var noncurrentVersionTransitions: [Amazon.S3.NoncurrentVersionTransition]?
        public var noncurrentVersionExpiration: Amazon.S3.NoncurrentVersionExpiration?
        public var abortIncompleteMultipartUpload: Amazon.S3.AbortIncompleteMultipartUpload?

        public init(
            status: Amazon.S3.LifecycleRule.Status,
            expiration: Amazon.S3.LifecycleExpiration? = nil,
            id: String? = nil,
            prefix: String? = nil,
            filter: Amazon.S3.LifecycleRuleFilter? = nil,
            transitions: [Amazon.S3.Transition]? = nil,
            noncurrentVersionTransitions: [Amazon.S3.NoncurrentVersionTransition]? = nil,
            noncurrentVersionExpiration: Amazon.S3.NoncurrentVersionExpiration? = nil,
            abortIncompleteMultipartUpload: Amazon.S3.AbortIncompleteMultipartUpload? = nil
        ) {
            self.status = status
            self.expiration = expiration
            self.id = id
            self.prefix = prefix
            self.filter = filter
            self.transitions = transitions
            self.noncurrentVersionTransitions = noncurrentVersionTransitions
            self.noncurrentVersionExpiration = noncurrentVersionExpiration
            self.abortIncompleteMultipartUpload = abortIncompleteMultipartUpload
        }
    }
}

extension Amazon.S3.LifecycleRule.Status {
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

extension Amazon.S3.LifecycleRule {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    status: try XML.Member("Status", Amazon.S3.LifecycleRule.Status.markup).required(in: xml),
                    expiration: try XML.Member("Expiration", Amazon.S3.LifecycleExpiration.markup).optional(in: xml),
                    id: try XML.Member("ID", String.markup).optional(in: xml),
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    filter: try XML.Member("Filter", Amazon.S3.LifecycleRuleFilter.markup).optional(in: xml),
                    transitions: try XML.Member(each: "Transition", Amazon.S3.Transition.markup).optional(in: xml),
                    noncurrentVersionTransitions: try XML.Member(each: "NoncurrentVersionTransition", Amazon.S3.NoncurrentVersionTransition.markup).optional(in: xml),
                    noncurrentVersionExpiration: try XML.Member("NoncurrentVersionExpiration", Amazon.S3.NoncurrentVersionExpiration.markup).optional(in: xml),
                    abortIncompleteMultipartUpload: try XML.Member("AbortIncompleteMultipartUpload", Amazon.S3.AbortIncompleteMultipartUpload.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Expiration", Amazon.S3.LifecycleExpiration.markup).write(value.expiration, into: &xml)
                try XML.Member("ID", String.markup).write(value.id, into: &xml)
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Filter", Amazon.S3.LifecycleRuleFilter.markup).write(value.filter, into: &xml)
                try XML.Member("Status", Amazon.S3.LifecycleRule.Status.markup).write(value.status, into: &xml)
                try XML.Member(each: "Transition", Amazon.S3.Transition.markup).write(value.transitions, into: &xml)
                try XML.Member(each: "NoncurrentVersionTransition", Amazon.S3.NoncurrentVersionTransition.markup).write(value.noncurrentVersionTransitions, into: &xml)
                try XML.Member("NoncurrentVersionExpiration", Amazon.S3.NoncurrentVersionExpiration.markup).write(value.noncurrentVersionExpiration, into: &xml)
                try XML.Member("AbortIncompleteMultipartUpload", Amazon.S3.AbortIncompleteMultipartUpload.markup).write(value.abortIncompleteMultipartUpload, into: &xml)
            }
        )
    }
}

extension Amazon.S3.LifecycleRule {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
