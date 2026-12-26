public import XML

extension Amazon.S3 {
    public struct AccessControlTranslation: Hashable, Sendable, XML.Coded {
        public let owner: Amazon.S3.AccessControlTranslation.Owner

        public init() {
            self.owner = .destination
        }

        private init(owner: Amazon.S3.AccessControlTranslation.Owner) {
            self.owner = owner
        }
    }
}

extension Amazon.S3.AccessControlTranslation.Owner {
    public var description: String { rawValue }
}

extension Amazon.S3.AccessControlTranslation {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    owner: try XML.Member("Owner", Amazon.S3.AccessControlTranslation.Owner.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Owner", Amazon.S3.AccessControlTranslation.Owner.markup).write(value.owner, into: &xml)
            }
        )
    }
}

extension Amazon.S3.AccessControlTranslation {
    public enum Owner: String, Hashable, Sendable, XML.Coded, CustomStringConvertible {
        case destination = "Destination"
    }
}
