public import XML

extension Amazon.S3 {
    public struct S3TablesDestinationResult: Hashable, Sendable, XML.Coded {
        public var tableBucketArn: String
        public var tableName: String
        public var tableArn: String
        public var tableNamespace: String

        public init(tableBucketArn: String, tableName: String, tableArn: String, tableNamespace: String) {
            self.tableBucketArn = tableBucketArn
            self.tableName = tableName
            self.tableArn = tableArn
            self.tableNamespace = tableNamespace
        }
    }
}

extension Amazon.S3.S3TablesDestinationResult {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    tableBucketArn: try XML.Member("TableBucketArn", String.markup).required(in: xml),
                    tableName: try XML.Member("TableName", String.markup).required(in: xml),
                    tableArn: try XML.Member("TableArn", String.markup).required(in: xml),
                    tableNamespace: try XML.Member("TableNamespace", String.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("TableBucketArn", String.markup).write(value.tableBucketArn, into: &xml)
                try XML.Member("TableName", String.markup).write(value.tableName, into: &xml)
                try XML.Member("TableArn", String.markup).write(value.tableArn, into: &xml)
                try XML.Member("TableNamespace", String.markup).write(value.tableNamespace, into: &xml)
            }
        )
    }
}
