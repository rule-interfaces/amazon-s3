public import XML

extension Amazon.S3 {
    public struct DefaultStorageClassConfiguration: Hashable, Sendable, XML.Coded {
        public var defaultStorageClass: Amazon.S3.DefaultStorageClassConfiguration.DefaultStorageClass

        public init(defaultStorageClass: Amazon.S3.DefaultStorageClassConfiguration.DefaultStorageClass) {
            self.defaultStorageClass = defaultStorageClass
        }
    }
}

extension Amazon.S3.DefaultStorageClassConfiguration.DefaultStorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "INTELLIGENT_TIERING": .intelligentTiering
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .intelligentTiering: "INTELLIGENT_TIERING"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.DefaultStorageClassConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    defaultStorageClass: try XML.Member("DefaultStorageClass", Amazon.S3.DefaultStorageClassConfiguration.DefaultStorageClass.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("DefaultStorageClass", Amazon.S3.DefaultStorageClassConfiguration.DefaultStorageClass.markup).write(value.defaultStorageClass, into: &xml)
            }
        )
    }
}

extension Amazon.S3.DefaultStorageClassConfiguration {
    public enum DefaultStorageClass: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case intelligentTiering
        case other(String)
    }
}
