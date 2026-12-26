public import XML

extension Amazon.S3 {
    public struct InventoryTableConfigurationResult: Hashable, Sendable, XML.Coded {
        public var configurationState: Amazon.S3.InventoryTableConfigurationResult.ConfigurationState
        public var tableStatus: String?
        public var error: Amazon.S3.ErrorDetails?
        public var tableName: String?
        public var tableArn: String?

        public init(
            configurationState: Amazon.S3.InventoryTableConfigurationResult.ConfigurationState,
            tableStatus: String? = nil,
            error: Amazon.S3.ErrorDetails? = nil,
            tableName: String? = nil,
            tableArn: String? = nil
        ) {
            self.configurationState = configurationState
            self.tableStatus = tableStatus
            self.error = error
            self.tableName = tableName
            self.tableArn = tableArn
        }
    }
}

extension Amazon.S3.InventoryTableConfigurationResult.ConfigurationState {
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

extension Amazon.S3.InventoryTableConfigurationResult {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    configurationState: try XML.Member("ConfigurationState", Amazon.S3.InventoryTableConfigurationResult.ConfigurationState.markup).required(in: xml),
                    tableStatus: try XML.Member("TableStatus", String.markup).optional(in: xml),
                    error: try XML.Member("Error", Amazon.S3.ErrorDetails.markup).optional(in: xml),
                    tableName: try XML.Member("TableName", String.markup).optional(in: xml),
                    tableArn: try XML.Member("TableArn", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ConfigurationState", Amazon.S3.InventoryTableConfigurationResult.ConfigurationState.markup).write(value.configurationState, into: &xml)
                try XML.Member("TableStatus", String.markup).write(value.tableStatus, into: &xml)
                try XML.Member("Error", Amazon.S3.ErrorDetails.markup).write(value.error, into: &xml)
                try XML.Member("TableName", String.markup).write(value.tableName, into: &xml)
                try XML.Member("TableArn", String.markup).write(value.tableArn, into: &xml)
            }
        )
    }
}

extension Amazon.S3.InventoryTableConfigurationResult {
    public enum ConfigurationState: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
