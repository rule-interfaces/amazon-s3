public import XML

extension Amazon.S3 {
    public struct OutputSerialization: Hashable, Sendable, XML.Coded {
        public var csv: Amazon.S3.CSVOutput?
        public var json: Amazon.S3.JSONOutput?

        public init(csv: Amazon.S3.CSVOutput? = nil, json: Amazon.S3.JSONOutput? = nil) {
            self.csv = csv
            self.json = json
        }
    }
}

extension Amazon.S3.OutputSerialization {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    csv: try XML.Member("CSV", Amazon.S3.CSVOutput.markup).optional(in: xml),
                    json: try XML.Member("JSON", Amazon.S3.JSONOutput.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("CSV", Amazon.S3.CSVOutput.markup).write(value.csv, into: &xml)
                try XML.Member("JSON", Amazon.S3.JSONOutput.markup).write(value.json, into: &xml)
            }
        )
    }
}
