public import XML

extension Amazon.S3 {
    public struct AnnotationTableConfiguration: Hashable, Sendable, XML.Coded {
        public var configurationState: Amazon.S3.AnnotationTableConfiguration.ConfigurationState
        public var encryptionConfiguration: Amazon.S3.MetadataTableEncryptionConfiguration?
        public var role: String?

        public init(
            configurationState: Amazon.S3.AnnotationTableConfiguration.ConfigurationState,
            encryptionConfiguration: Amazon.S3.MetadataTableEncryptionConfiguration? = nil,
            role: String? = nil
        ) {
            self.configurationState = configurationState
            self.encryptionConfiguration = encryptionConfiguration
            self.role = role
        }
    }
}

extension Amazon.S3.AnnotationTableConfiguration.ConfigurationState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.AnnotationTableConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    configurationState: try XML.Member("ConfigurationState", Amazon.S3.AnnotationTableConfiguration.ConfigurationState.markup).required(in: xml),
                    encryptionConfiguration: try XML.Member("EncryptionConfiguration", Amazon.S3.MetadataTableEncryptionConfiguration.markup).optional(in: xml),
                    role: try XML.Member("Role", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ConfigurationState", Amazon.S3.AnnotationTableConfiguration.ConfigurationState.markup).write(value.configurationState, into: &xml)
                try XML.Member("EncryptionConfiguration", Amazon.S3.MetadataTableEncryptionConfiguration.markup).write(value.encryptionConfiguration, into: &xml)
                try XML.Member("Role", String.markup).write(value.role, into: &xml)
            }
        )
    }
}

extension Amazon.S3.AnnotationTableConfiguration {
    public enum ConfigurationState: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
