public import XML

extension Amazon.S3 {
    public struct StorageClassAnalysisDataExport: Hashable, Sendable, XML.Coded {
        public let outputSchemaVersion: Amazon.S3.StorageClassAnalysisDataExport.OutputSchemaVersion
        public var destination: Amazon.S3.AnalyticsExportDestination

        public init(destination: Amazon.S3.AnalyticsExportDestination) {
            self.destination = destination
            self.outputSchemaVersion = .v1
        }

        private init(outputSchemaVersion: Amazon.S3.StorageClassAnalysisDataExport.OutputSchemaVersion, destination: Amazon.S3.AnalyticsExportDestination) {
            self.outputSchemaVersion = outputSchemaVersion
            self.destination = destination
        }
    }
}

extension Amazon.S3.StorageClassAnalysisDataExport.OutputSchemaVersion {
    public var description: String { rawValue }
}

extension Amazon.S3.StorageClassAnalysisDataExport {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    outputSchemaVersion: try XML.Member("OutputSchemaVersion", Amazon.S3.StorageClassAnalysisDataExport.OutputSchemaVersion.markup).required(in: xml),
                    destination: try XML.Member("Destination", Amazon.S3.AnalyticsExportDestination.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("OutputSchemaVersion", Amazon.S3.StorageClassAnalysisDataExport.OutputSchemaVersion.markup).write(value.outputSchemaVersion, into: &xml)
                try XML.Member("Destination", Amazon.S3.AnalyticsExportDestination.markup).write(value.destination, into: &xml)
            }
        )
    }
}

extension Amazon.S3.StorageClassAnalysisDataExport {
    public enum OutputSchemaVersion: String, Hashable, Sendable, XML.Coded, CustomStringConvertible {
        case v1 = "V_1"
    }
}
