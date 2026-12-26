public import XML

extension Amazon.S3 {
    public struct RedirectAllRequestsTo: Hashable, Sendable, XML.Coded {
        public var hostName: String
        public var `protocol`: Amazon.S3.RedirectAllRequestsTo.ProtocolValue?

        public init(hostName: String, protocol: Amazon.S3.RedirectAllRequestsTo.ProtocolValue? = nil) {
            self.hostName = hostName
            self.`protocol` = `protocol`
        }
    }
}

extension Amazon.S3.RedirectAllRequestsTo.ProtocolValue {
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

extension Amazon.S3.RedirectAllRequestsTo {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    hostName: try XML.Member("HostName", String.markup).required(in: xml),
                    protocol: try XML.Member("Protocol", Amazon.S3.RedirectAllRequestsTo.ProtocolValue.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("HostName", String.markup).write(value.hostName, into: &xml)
                try XML.Member("Protocol", Amazon.S3.RedirectAllRequestsTo.ProtocolValue.markup).write(value.`protocol`, into: &xml)
            }
        )
    }
}

extension Amazon.S3.RedirectAllRequestsTo {
    public enum ProtocolValue: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case https
        case other(String)
    }
}
