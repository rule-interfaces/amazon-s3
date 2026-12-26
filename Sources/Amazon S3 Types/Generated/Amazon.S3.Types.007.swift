public import XML

extension Amazon.S3 {
    public struct S3TablesDestination: Hashable, Sendable, XML.Coded {
        public var tableBucketArn: String
        public var tableName: String

        public init(tableBucketArn: String, tableName: String) {
            self.tableBucketArn = tableBucketArn
            self.tableName = tableName
        }
    }
}

extension Amazon.S3.S3TablesDestination {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    tableBucketArn: try XML.Member("TableBucketArn", String.markup).required(in: xml),
                    tableName: try XML.Member("TableName", String.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("TableBucketArn", String.markup).write(value.tableBucketArn, into: &xml)
                try XML.Member("TableName", String.markup).write(value.tableName, into: &xml)
            }
        )
    }
}
