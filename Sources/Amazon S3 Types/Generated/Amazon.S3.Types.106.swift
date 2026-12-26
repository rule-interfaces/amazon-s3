public import XML

extension Amazon.S3 {
    public struct Redirect: Hashable, Sendable, XML.Coded {
        public var hostName: String?
        public var httpRedirectCode: String?
        public var `protocol`: Amazon.S3.Redirect.ProtocolValue?
        public var replaceKeyPrefixWith: String?
        public var replaceKeyWith: String?

        public init(hostName: String? = nil, httpRedirectCode: String? = nil, protocol: Amazon.S3.Redirect.ProtocolValue? = nil, replaceKeyPrefixWith: String? = nil, replaceKeyWith: String? = nil) {
            self.hostName = hostName
            self.httpRedirectCode = httpRedirectCode
            self.`protocol` = `protocol`
            self.replaceKeyPrefixWith = replaceKeyPrefixWith
            self.replaceKeyWith = replaceKeyWith
        }
    }
}

extension Amazon.S3.Redirect.ProtocolValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "https": .https
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .https: "https"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.Redirect {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    hostName: try XML.Member("HostName", String.markup).optional(in: xml),
                    httpRedirectCode: try XML.Member("HttpRedirectCode", String.markup).optional(in: xml),
                    protocol: try XML.Member("Protocol", Amazon.S3.Redirect.ProtocolValue.markup).optional(in: xml),
                    replaceKeyPrefixWith: try XML.Member("ReplaceKeyPrefixWith", String.markup).optional(in: xml),
                    replaceKeyWith: try XML.Member("ReplaceKeyWith", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("HostName", String.markup).write(value.hostName, into: &xml)
                try XML.Member("HttpRedirectCode", String.markup).write(value.httpRedirectCode, into: &xml)
                try XML.Member("Protocol", Amazon.S3.Redirect.ProtocolValue.markup).write(value.`protocol`, into: &xml)
                try XML.Member("ReplaceKeyPrefixWith", String.markup).write(value.replaceKeyPrefixWith, into: &xml)
                try XML.Member("ReplaceKeyWith", String.markup).write(value.replaceKeyWith, into: &xml)
            }
        )
    }
}

extension Amazon.S3.Redirect {
    public enum ProtocolValue: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case https
        case other(String)
    }
}
