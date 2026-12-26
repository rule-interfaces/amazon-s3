public import XML

extension Amazon.S3 {
    public struct TargetGrant: Hashable, Sendable, XML.Coded {
        public var grantee: Amazon.S3.Grantee?
        public var permission: Amazon.S3.TargetGrant.Permission?

        public init(grantee: Amazon.S3.Grantee? = nil, permission: Amazon.S3.TargetGrant.Permission? = nil) {
            self.grantee = grantee
            self.permission = permission
        }
    }
}

extension Amazon.S3.TargetGrant.Permission {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_CONTROL": .fullControl
            case "READ": .read
            case "WRITE": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullControl: "FULL_CONTROL"
        case .read: "READ"
        case .write: "WRITE"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.TargetGrant {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    grantee: try XML.Member("Grantee", Amazon.S3.Grantee.markup).optional(in: xml),
                    permission: try XML.Member("Permission", Amazon.S3.TargetGrant.Permission.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Grantee", Amazon.S3.Grantee.markup).write(value.grantee, into: &xml)
                try XML.Member("Permission", Amazon.S3.TargetGrant.Permission.markup).write(value.permission, into: &xml)
            }
        )
    }
}

extension Amazon.S3.TargetGrant {
    public enum Permission: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case fullControl
        case read
        case write
        case other(String)
    }
}
