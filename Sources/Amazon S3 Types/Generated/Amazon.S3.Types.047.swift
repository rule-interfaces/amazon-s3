public import XML

extension Amazon.S3 {
    public struct InventoryConfiguration: Hashable, Sendable, XML.Coded {
        public var destination: Amazon.S3.InventoryDestination
        public var isEnabled: Bool
        public var id: String
        public var includedObjectVersions: Amazon.S3.InventoryConfiguration.IncludedObjectVersions
        public var schedule: Amazon.S3.InventorySchedule
        public var filter: Amazon.S3.InventoryFilter?
        public var optionalFields: [Amazon.S3.InventoryConfiguration.OptionalFields]?

        public init(
            destination: Amazon.S3.InventoryDestination,
            isEnabled: Bool,
            id: String,
            includedObjectVersions: Amazon.S3.InventoryConfiguration.IncludedObjectVersions,
            schedule: Amazon.S3.InventorySchedule,
            filter: Amazon.S3.InventoryFilter? = nil,
            optionalFields: [Amazon.S3.InventoryConfiguration.OptionalFields]? = nil
        ) {
            self.destination = destination
            self.isEnabled = isEnabled
            self.id = id
            self.includedObjectVersions = includedObjectVersions
            self.schedule = schedule
            self.filter = filter
            self.optionalFields = optionalFields
        }
    }
}

extension Amazon.S3.InventoryConfiguration.IncludedObjectVersions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "All": .all
            case "Current": .current
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "All"
        case .current: "Current"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.InventoryConfiguration.OptionalFields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Size": .size
            case "LastModifiedDate": .lastModifiedDate
            case "StorageClass": .storageClass
            case "ETag": .eTag
            case "IsMultipartUploaded": .isMultipartUploaded
            case "ReplicationStatus": .replicationStatus
            case "EncryptionStatus": .encryptionStatus
            case "ObjectLockRetainUntilDate": .objectLockRetainUntilDate
            case "ObjectLockMode": .objectLockMode
            case "ObjectLockLegalHoldStatus": .objectLockLegalHoldStatus
            case "ObjectLockEventHoldStatus": .objectLockEventHoldStatus
            case "ObjectLockEventHoldDuration": .objectLockEventHoldDuration
            case "IntelligentTieringAccessTier": .intelligentTieringAccessTier
            case "BucketKeyStatus": .bucketKeyStatus
            case "ChecksumAlgorithm": .checksumAlgorithm
            case "ObjectAccessControlList": .objectAccessControlList
            case "ObjectOwner": .objectOwner
            case "LifecycleExpirationDate": .lifecycleExpirationDate
            case "IntelligentTieringReferenceDate": .intelligentTieringReferenceDate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .size: "Size"
        case .lastModifiedDate: "LastModifiedDate"
        case .storageClass: "StorageClass"
        case .eTag: "ETag"
        case .isMultipartUploaded: "IsMultipartUploaded"
        case .replicationStatus: "ReplicationStatus"
        case .encryptionStatus: "EncryptionStatus"
        case .objectLockRetainUntilDate: "ObjectLockRetainUntilDate"
        case .objectLockMode: "ObjectLockMode"
        case .objectLockLegalHoldStatus: "ObjectLockLegalHoldStatus"
        case .objectLockEventHoldStatus: "ObjectLockEventHoldStatus"
        case .objectLockEventHoldDuration: "ObjectLockEventHoldDuration"
        case .intelligentTieringAccessTier: "IntelligentTieringAccessTier"
        case .bucketKeyStatus: "BucketKeyStatus"
        case .checksumAlgorithm: "ChecksumAlgorithm"
        case .objectAccessControlList: "ObjectAccessControlList"
        case .objectOwner: "ObjectOwner"
        case .lifecycleExpirationDate: "LifecycleExpirationDate"
        case .intelligentTieringReferenceDate: "IntelligentTieringReferenceDate"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.InventoryConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    destination: try XML.Member("Destination", Amazon.S3.InventoryDestination.markup).required(in: xml),
                    isEnabled: try XML.Member("IsEnabled", Bool.markup).required(in: xml),
                    id: try XML.Member("Id", String.markup).required(in: xml),
                    includedObjectVersions: try XML.Member("IncludedObjectVersions", Amazon.S3.InventoryConfiguration.IncludedObjectVersions.markup).required(in: xml),
                    schedule: try XML.Member("Schedule", Amazon.S3.InventorySchedule.markup).required(in: xml),
                    filter: try XML.Member("Filter", Amazon.S3.InventoryFilter.markup).optional(in: xml),
                    optionalFields: try XML.Member("OptionalFields", XML.Coder.list("Field", Amazon.S3.InventoryConfiguration.OptionalFields.markup)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Destination", Amazon.S3.InventoryDestination.markup).write(value.destination, into: &xml)
                try XML.Member("IsEnabled", Bool.markup).write(value.isEnabled, into: &xml)
                try XML.Member("Filter", Amazon.S3.InventoryFilter.markup).write(value.filter, into: &xml)
                try XML.Member("Id", String.markup).write(value.id, into: &xml)
                try XML.Member("IncludedObjectVersions", Amazon.S3.InventoryConfiguration.IncludedObjectVersions.markup).write(value.includedObjectVersions, into: &xml)
                try XML.Member("OptionalFields", XML.Coder.list("Field", Amazon.S3.InventoryConfiguration.OptionalFields.markup)).write(value.optionalFields, into: &xml)
                try XML.Member("Schedule", Amazon.S3.InventorySchedule.markup).write(value.schedule, into: &xml)
            }
        )
    }
}

extension Amazon.S3.InventoryConfiguration {
    public enum IncludedObjectVersions: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case current
        case other(String)
    }
}

extension Amazon.S3.InventoryConfiguration {
    public enum OptionalFields: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case size
        case lastModifiedDate
        case storageClass
        case eTag
        case isMultipartUploaded
        case replicationStatus
        case encryptionStatus
        case objectLockRetainUntilDate
        case objectLockMode
        case objectLockLegalHoldStatus
        case objectLockEventHoldStatus
        case objectLockEventHoldDuration
        case intelligentTieringAccessTier
        case bucketKeyStatus
        case checksumAlgorithm
        case objectAccessControlList
        case objectOwner
        case lifecycleExpirationDate
        case intelligentTieringReferenceDate
        case other(String)
    }
}
