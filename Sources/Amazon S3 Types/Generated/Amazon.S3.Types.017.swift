public import XML

extension Amazon.S3 {
    public struct Tiering: Hashable, Sendable, XML.Coded {
        public var days: Int32
        public var accessTier: Amazon.S3.Tiering.AccessTier

        public init(days: Int32, accessTier: Amazon.S3.Tiering.AccessTier) {
            self.days = days
            self.accessTier = accessTier
        }
    }
}

extension Amazon.S3.Tiering.AccessTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARCHIVE_ACCESS": .archiveAccess
            case "DEEP_ARCHIVE_ACCESS": .deepArchiveAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .archiveAccess: "ARCHIVE_ACCESS"
        case .deepArchiveAccess: "DEEP_ARCHIVE_ACCESS"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.Tiering {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    days: try XML.Member("Days", Int32.markup).required(in: xml),
                    accessTier: try XML.Member("AccessTier", Amazon.S3.Tiering.AccessTier.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Days", Int32.markup).write(value.days, into: &xml)
                try XML.Member("AccessTier", Amazon.S3.Tiering.AccessTier.markup).write(value.accessTier, into: &xml)
            }
        )
    }
}

extension Amazon.S3.Tiering {
    public enum AccessTier: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case archiveAccess
        case deepArchiveAccess
        case other(String)
    }
}
