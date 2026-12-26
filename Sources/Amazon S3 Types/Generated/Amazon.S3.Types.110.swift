public import XML

extension Amazon.S3 {
    public struct Grant: Hashable, Sendable, XML.Coded {
        public var grantee: Amazon.S3.Grantee?
        public var permission: Amazon.S3.Grant.Permission?

        public init(grantee: Amazon.S3.Grantee? = nil, permission: Amazon.S3.Grant.Permission? = nil) {
            self.grantee = grantee
            self.permission = permission
        }
    }
}

extension Amazon.S3.Grant.Permission {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_CONTROL": .fullControl
            case "WRITE": .write
            case "WRITE_ACP": .writeAcp
            case "READ": .read
            case "READ_ACP": .readAcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullControl: "FULL_CONTROL"
        case .write: "WRITE"
        case .writeAcp: "WRITE_ACP"
        case .read: "READ"
        case .readAcp: "READ_ACP"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.Grant {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    grantee: try XML.Member("Grantee", Amazon.S3.Grantee.markup).optional(in: xml),
                    permission: try XML.Member("Permission", Amazon.S3.Grant.Permission.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Grantee", Amazon.S3.Grantee.markup).write(value.grantee, into: &xml)
                try XML.Member("Permission", Amazon.S3.Grant.Permission.markup).write(value.permission, into: &xml)
            }
        )
    }
}

extension Amazon.S3.Grant {
    public enum Permission: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case fullControl
        case write
        case writeAcp
        case read
        case readAcp
        case other(String)
    }
}
