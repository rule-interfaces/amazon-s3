public import XML

extension Amazon.S3 {
    public struct GlacierJobParameters: Hashable, Sendable, XML.Coded {
        public var tier: Amazon.S3.GlacierJobParameters.Tier

        public init(tier: Amazon.S3.GlacierJobParameters.Tier) {
            self.tier = tier
        }
    }
}

extension Amazon.S3.GlacierJobParameters.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard": .standard
            case "Bulk": .bulk
            case "Expedited": .expedited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "Standard"
        case .bulk: "Bulk"
        case .expedited: "Expedited"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.GlacierJobParameters {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    tier: try XML.Member("Tier", Amazon.S3.GlacierJobParameters.Tier.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Tier", Amazon.S3.GlacierJobParameters.Tier.markup).write(value.tier, into: &xml)
            }
        )
    }
}

extension Amazon.S3.GlacierJobParameters {
    public enum Tier: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bulk
        case expedited
        case other(String)
    }
}
