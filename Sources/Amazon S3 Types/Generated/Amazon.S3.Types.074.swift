public import XML

extension Amazon.S3 {
    public struct RestoreRequest: Hashable, Sendable, XML.Coded {
        public var days: Int32?
        public var glacierJobParameters: Amazon.S3.GlacierJobParameters?
        public var type: String?
        public var tier: Amazon.S3.RestoreRequest.Tier?
        public var description: String?
        public var selectParameters: Amazon.S3.SelectParameters?
        public var outputLocation: Amazon.S3.OutputLocation?

        public init(
            days: Int32? = nil,
            glacierJobParameters: Amazon.S3.GlacierJobParameters? = nil,
            type: String? = nil,
            tier: Amazon.S3.RestoreRequest.Tier? = nil,
            description: String? = nil,
            selectParameters: Amazon.S3.SelectParameters? = nil,
            outputLocation: Amazon.S3.OutputLocation? = nil
        ) {
            self.days = days
            self.glacierJobParameters = glacierJobParameters
            self.type = type
            self.tier = tier
            self.description = description
            self.selectParameters = selectParameters
            self.outputLocation = outputLocation
        }
    }
}

extension Amazon.S3.RestoreRequest.Tier {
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

extension Amazon.S3.RestoreRequest {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    days: try XML.Member("Days", Int32.markup).optional(in: xml),
                    glacierJobParameters: try XML.Member("GlacierJobParameters", Amazon.S3.GlacierJobParameters.markup).optional(in: xml),
                    type: try XML.Member("Type", String.markup).optional(in: xml),
                    tier: try XML.Member("Tier", Amazon.S3.RestoreRequest.Tier.markup).optional(in: xml),
                    description: try XML.Member("Description", String.markup).optional(in: xml),
                    selectParameters: try XML.Member("SelectParameters", Amazon.S3.SelectParameters.markup).optional(in: xml),
                    outputLocation: try XML.Member("OutputLocation", Amazon.S3.OutputLocation.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Days", Int32.markup).write(value.days, into: &xml)
                try XML.Member("GlacierJobParameters", Amazon.S3.GlacierJobParameters.markup).write(value.glacierJobParameters, into: &xml)
                try XML.Member("Type", String.markup).write(value.type, into: &xml)
                try XML.Member("Tier", Amazon.S3.RestoreRequest.Tier.markup).write(value.tier, into: &xml)
                try XML.Member("Description", String.markup).write(value.description, into: &xml)
                try XML.Member("SelectParameters", Amazon.S3.SelectParameters.markup).write(value.selectParameters, into: &xml)
                try XML.Member("OutputLocation", Amazon.S3.OutputLocation.markup).write(value.outputLocation, into: &xml)
            }
        )
    }
}

extension Amazon.S3.RestoreRequest {
    public enum Tier: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case bulk
        case expedited
        case other(String)
    }
}
