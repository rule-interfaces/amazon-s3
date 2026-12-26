public import XML

extension Amazon.S3 {
    public struct ReplicationRule: Hashable, Sendable, XML.Coded {
        public var status: Amazon.S3.ReplicationRule.Status
        public var destination: Amazon.S3.Destination
        public var id: String?
        public var priority: Int32?
        public var prefix: String?
        public var filter: Amazon.S3.ReplicationRuleFilter?
        public var sourceSelectionCriteria: Amazon.S3.SourceSelectionCriteria?
        public var existingObjectReplication: Amazon.S3.ExistingObjectReplication?
        public var deleteMarkerReplication: Amazon.S3.DeleteMarkerReplication?

        public init(
            status: Amazon.S3.ReplicationRule.Status,
            destination: Amazon.S3.Destination,
            id: String? = nil,
            priority: Int32? = nil,
            prefix: String? = nil,
            filter: Amazon.S3.ReplicationRuleFilter? = nil,
            sourceSelectionCriteria: Amazon.S3.SourceSelectionCriteria? = nil,
            existingObjectReplication: Amazon.S3.ExistingObjectReplication? = nil,
            deleteMarkerReplication: Amazon.S3.DeleteMarkerReplication? = nil
        ) {
            self.status = status
            self.destination = destination
            self.id = id
            self.priority = priority
            self.prefix = prefix
            self.filter = filter
            self.sourceSelectionCriteria = sourceSelectionCriteria
            self.existingObjectReplication = existingObjectReplication
            self.deleteMarkerReplication = deleteMarkerReplication
        }
    }
}

extension Amazon.S3.ReplicationRule.Status {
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

extension Amazon.S3.ReplicationRule {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    status: try XML.Member("Status", Amazon.S3.ReplicationRule.Status.markup).required(in: xml),
                    destination: try XML.Member("Destination", Amazon.S3.Destination.markup).required(in: xml),
                    id: try XML.Member("ID", String.markup).optional(in: xml),
                    priority: try XML.Member("Priority", Int32.markup).optional(in: xml),
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    filter: try XML.Member("Filter", Amazon.S3.ReplicationRuleFilter.markup).optional(in: xml),
                    sourceSelectionCriteria: try XML.Member("SourceSelectionCriteria", Amazon.S3.SourceSelectionCriteria.markup).optional(in: xml),
                    existingObjectReplication: try XML.Member("ExistingObjectReplication", Amazon.S3.ExistingObjectReplication.markup).optional(in: xml),
                    deleteMarkerReplication: try XML.Member("DeleteMarkerReplication", Amazon.S3.DeleteMarkerReplication.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ID", String.markup).write(value.id, into: &xml)
                try XML.Member("Priority", Int32.markup).write(value.priority, into: &xml)
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Filter", Amazon.S3.ReplicationRuleFilter.markup).write(value.filter, into: &xml)
                try XML.Member("Status", Amazon.S3.ReplicationRule.Status.markup).write(value.status, into: &xml)
                try XML.Member("SourceSelectionCriteria", Amazon.S3.SourceSelectionCriteria.markup).write(value.sourceSelectionCriteria, into: &xml)
                try XML.Member("ExistingObjectReplication", Amazon.S3.ExistingObjectReplication.markup).write(value.existingObjectReplication, into: &xml)
                try XML.Member("Destination", Amazon.S3.Destination.markup).write(value.destination, into: &xml)
                try XML.Member("DeleteMarkerReplication", Amazon.S3.DeleteMarkerReplication.markup).write(value.deleteMarkerReplication, into: &xml)
            }
        )
    }
}

extension Amazon.S3.ReplicationRule {
    public enum Status: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
