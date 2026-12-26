public import XML

extension Amazon.S3 {
    public struct Grantee: Hashable, Sendable, XML.Coded {
        public var type: Amazon.S3.Grantee.TypeValue
        public var displayName: String?
        public var emailAddress: String?
        public var id: String?
        public var uri: String?

        public init(type: Amazon.S3.Grantee.TypeValue, displayName: String? = nil, emailAddress: String? = nil, id: String? = nil, uri: String? = nil) {
            self.type = type
            self.displayName = displayName
            self.emailAddress = emailAddress
            self.id = id
            self.uri = uri
        }
    }
}

extension Amazon.S3.Grantee.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CanonicalUser": .canonicalUser
            case "AmazonCustomerByEmail": .amazonCustomerByEmail
            case "Group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canonicalUser: "CanonicalUser"
        case .amazonCustomerByEmail: "AmazonCustomerByEmail"
        case .group: "Group"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.Grantee {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    type: try XML.Member(attribute: XML.Tag("type", prefix: "xsi", namespace: "http://www.w3.org/2001/XMLSchema-instance"), Amazon.S3.Grantee.TypeValue.markup).required(in: xml),
                    displayName: try XML.Member("DisplayName", String.markup).optional(in: xml),
                    emailAddress: try XML.Member("EmailAddress", String.markup).optional(in: xml),
                    id: try XML.Member("ID", String.markup).optional(in: xml),
                    uri: try XML.Member("URI", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("DisplayName", String.markup).write(value.displayName, into: &xml)
                try XML.Member("EmailAddress", String.markup).write(value.emailAddress, into: &xml)
                try XML.Member("ID", String.markup).write(value.id, into: &xml)
                try XML.Member("URI", String.markup).write(value.uri, into: &xml)
                try XML.Member(attribute: XML.Tag("type", prefix: "xsi", namespace: "http://www.w3.org/2001/XMLSchema-instance"), Amazon.S3.Grantee.TypeValue.markup).write(value.type, into: &xml)
            }
        )
    }
}

extension Amazon.S3.Grantee {
    public enum TypeValue: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case canonicalUser
        case amazonCustomerByEmail
        case group
        case other(String)
    }
}
