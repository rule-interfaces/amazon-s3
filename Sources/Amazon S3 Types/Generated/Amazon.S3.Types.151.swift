public import XML

extension Amazon.S3 {
    public struct NoncurrentVersionTransition: Hashable, Sendable, XML.Coded {
        public var noncurrentDays: Int32?
        public var storageClass: Amazon.S3.NoncurrentVersionTransition.StorageClass?
        public var newerNoncurrentVersions: Int32?

        public init(noncurrentDays: Int32? = nil, storageClass: Amazon.S3.NoncurrentVersionTransition.StorageClass? = nil, newerNoncurrentVersions: Int32? = nil) {
            self.noncurrentDays = noncurrentDays
            self.storageClass = storageClass
            self.newerNoncurrentVersions = newerNoncurrentVersions
        }
    }
}

extension Amazon.S3.NoncurrentVersionTransition.StorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLACIER": .glacier
            case "STANDARD_IA": .standardIa
            case "ONEZONE_IA": .onezoneIa
            case "INTELLIGENT_TIERING": .intelligentTiering
            case "DEEP_ARCHIVE": .deepArchive
            case "GLACIER_IR": .glacierIr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .glacier: "GLACIER"
        case .standardIa: "STANDARD_IA"
        case .onezoneIa: "ONEZONE_IA"
        case .intelligentTiering: "INTELLIGENT_TIERING"
        case .deepArchive: "DEEP_ARCHIVE"
        case .glacierIr: "GLACIER_IR"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.NoncurrentVersionTransition {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    noncurrentDays: try XML.Member("NoncurrentDays", Int32.markup).optional(in: xml),
                    storageClass: try XML.Member("StorageClass", Amazon.S3.NoncurrentVersionTransition.StorageClass.markup).optional(in: xml),
                    newerNoncurrentVersions: try XML.Member("NewerNoncurrentVersions", Int32.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("NoncurrentDays", Int32.markup).write(value.noncurrentDays, into: &xml)
                try XML.Member("StorageClass", Amazon.S3.NoncurrentVersionTransition.StorageClass.markup).write(value.storageClass, into: &xml)
                try XML.Member("NewerNoncurrentVersions", Int32.markup).write(value.newerNoncurrentVersions, into: &xml)
            }
        )
    }
}

extension Amazon.S3.NoncurrentVersionTransition {
    public enum StorageClass: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case glacier
        case standardIa
        case onezoneIa
        case intelligentTiering
        case deepArchive
        case glacierIr
        case other(String)
    }
}
