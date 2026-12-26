public import XML

extension Amazon.S3 {
    public struct InputSerialization: Hashable, Sendable, XML.Coded {
        public var csv: Amazon.S3.CSVInput?
        public var compressionType: Amazon.S3.InputSerialization.CompressionType?
        public var json: Amazon.S3.JSONInput?
        public var parquet: XML?

        public init(csv: Amazon.S3.CSVInput? = nil, compressionType: Amazon.S3.InputSerialization.CompressionType? = nil, json: Amazon.S3.JSONInput? = nil, parquet: XML? = nil) {
            self.csv = csv
            self.compressionType = compressionType
            self.json = json
            self.parquet = parquet
        }
    }
}

extension Amazon.S3.InputSerialization.CompressionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "GZIP": .gzip
            case "BZIP2": .bzip2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .gzip: "GZIP"
        case .bzip2: "BZIP2"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.InputSerialization {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    csv: try XML.Member("CSV", Amazon.S3.CSVInput.markup).optional(in: xml),
                    compressionType: try XML.Member("CompressionType", Amazon.S3.InputSerialization.CompressionType.markup).optional(in: xml),
                    json: try XML.Member("JSON", Amazon.S3.JSONInput.markup).optional(in: xml),
                    parquet: try XML.Member("Parquet", XML.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("CSV", Amazon.S3.CSVInput.markup).write(value.csv, into: &xml)
                try XML.Member("CompressionType", Amazon.S3.InputSerialization.CompressionType.markup).write(value.compressionType, into: &xml)
                try XML.Member("JSON", Amazon.S3.JSONInput.markup).write(value.json, into: &xml)
                try XML.Member("Parquet", XML.markup).write(value.parquet, into: &xml)
            }
        )
    }
}

extension Amazon.S3.InputSerialization {
    public enum CompressionType: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case gzip
        case bzip2
        case other(String)
    }
}
