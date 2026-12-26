public import XML

extension Amazon.S3 {
    public struct JournalTableConfigurationResult: Hashable, Sendable, XML.Coded {
        public var tableStatus: String
        public var tableName: String
        public var recordExpiration: Amazon.S3.RecordExpiration
        public var error: Amazon.S3.ErrorDetails?
        public var tableArn: String?

        public init(tableStatus: String, tableName: String, recordExpiration: Amazon.S3.RecordExpiration, error: Amazon.S3.ErrorDetails? = nil, tableArn: String? = nil) {
            self.tableStatus = tableStatus
            self.tableName = tableName
            self.recordExpiration = recordExpiration
            self.error = error
            self.tableArn = tableArn
        }
    }
}

extension Amazon.S3.JournalTableConfigurationResult {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    tableStatus: try XML.Member("TableStatus", String.markup).required(in: xml),
                    tableName: try XML.Member("TableName", String.markup).required(in: xml),
                    recordExpiration: try XML.Member("RecordExpiration", Amazon.S3.RecordExpiration.markup).required(in: xml),
                    error: try XML.Member("Error", Amazon.S3.ErrorDetails.markup).optional(in: xml),
                    tableArn: try XML.Member("TableArn", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("TableStatus", String.markup).write(value.tableStatus, into: &xml)
                try XML.Member("Error", Amazon.S3.ErrorDetails.markup).write(value.error, into: &xml)
                try XML.Member("TableName", String.markup).write(value.tableName, into: &xml)
                try XML.Member("TableArn", String.markup).write(value.tableArn, into: &xml)
                try XML.Member("RecordExpiration", Amazon.S3.RecordExpiration.markup).write(value.recordExpiration, into: &xml)
            }
        )
    }
}
