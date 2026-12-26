public import XML

extension Amazon.S3 {
    public struct StorageClassAnalysis: Hashable, Sendable, XML.Coded {
        public var dataExport: Amazon.S3.StorageClassAnalysisDataExport?

        public init(dataExport: Amazon.S3.StorageClassAnalysisDataExport? = nil) {
            self.dataExport = dataExport
        }
    }
}

extension Amazon.S3.StorageClassAnalysis {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    dataExport: try XML.Member("DataExport", Amazon.S3.StorageClassAnalysisDataExport.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("DataExport", Amazon.S3.StorageClassAnalysisDataExport.markup).write(value.dataExport, into: &xml)
            }
        )
    }
}
