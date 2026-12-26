public import XML

extension Amazon.S3 {
    public struct MetadataConfigurationResult: Hashable, Sendable, XML.Coded {
        public var destinationResult: Amazon.S3.DestinationResult
        public var journalTableConfigurationResult: Amazon.S3.JournalTableConfigurationResult?
        public var inventoryTableConfigurationResult: Amazon.S3.InventoryTableConfigurationResult?
        public var annotationTableConfigurationResult: Amazon.S3.AnnotationTableConfigurationResult?

        public init(
            destinationResult: Amazon.S3.DestinationResult,
            journalTableConfigurationResult: Amazon.S3.JournalTableConfigurationResult? = nil,
            inventoryTableConfigurationResult: Amazon.S3.InventoryTableConfigurationResult? = nil,
            annotationTableConfigurationResult: Amazon.S3.AnnotationTableConfigurationResult? = nil
        ) {
            self.destinationResult = destinationResult
            self.journalTableConfigurationResult = journalTableConfigurationResult
            self.inventoryTableConfigurationResult = inventoryTableConfigurationResult
            self.annotationTableConfigurationResult = annotationTableConfigurationResult
        }
    }
}

extension Amazon.S3.MetadataConfigurationResult {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    destinationResult: try XML.Member("DestinationResult", Amazon.S3.DestinationResult.markup).required(in: xml),
                    journalTableConfigurationResult: try XML.Member("JournalTableConfigurationResult", Amazon.S3.JournalTableConfigurationResult.markup).optional(in: xml),
                    inventoryTableConfigurationResult: try XML.Member("InventoryTableConfigurationResult", Amazon.S3.InventoryTableConfigurationResult.markup).optional(in: xml),
                    annotationTableConfigurationResult: try XML.Member("AnnotationTableConfigurationResult", Amazon.S3.AnnotationTableConfigurationResult.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("DestinationResult", Amazon.S3.DestinationResult.markup).write(value.destinationResult, into: &xml)
                try XML.Member("JournalTableConfigurationResult", Amazon.S3.JournalTableConfigurationResult.markup).write(value.journalTableConfigurationResult, into: &xml)
                try XML.Member("InventoryTableConfigurationResult", Amazon.S3.InventoryTableConfigurationResult.markup).write(value.inventoryTableConfigurationResult, into: &xml)
                try XML.Member("AnnotationTableConfigurationResult", Amazon.S3.AnnotationTableConfigurationResult.markup).write(value.annotationTableConfigurationResult, into: &xml)
            }
        )
    }
}
