public import XML

extension Amazon.S3 {
    public struct BlockedEncryptionTypes: Hashable, Sendable, XML.Coded {
        public var encryptionType: [Amazon.S3.BlockedEncryptionTypes.EncryptionType]?

        public init(encryptionType: [Amazon.S3.BlockedEncryptionTypes.EncryptionType]? = nil) {
            self.encryptionType = encryptionType
        }
    }
}

extension Amazon.S3.BlockedEncryptionTypes.EncryptionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "SSE-C": .sseC
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .sseC: "SSE-C"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.BlockedEncryptionTypes {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    encryptionType: try XML.Member(each: "EncryptionType", Amazon.S3.BlockedEncryptionTypes.EncryptionType.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "EncryptionType", Amazon.S3.BlockedEncryptionTypes.EncryptionType.markup).write(value.encryptionType, into: &xml)
            }
        )
    }
}

extension Amazon.S3.BlockedEncryptionTypes {
    public enum EncryptionType: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case sseC
        case other(String)
    }
}
