public import XML

extension Amazon.S3 {
    public struct MetadataTableEncryptionConfiguration: Hashable, Sendable, XML.Coded {
        public var sseAlgorithm: Amazon.S3.MetadataTableEncryptionConfiguration.SseAlgorithm
        public var kmsKeyArn: String?

        public init(sseAlgorithm: Amazon.S3.MetadataTableEncryptionConfiguration.SseAlgorithm, kmsKeyArn: String? = nil) {
            self.sseAlgorithm = sseAlgorithm
            self.kmsKeyArn = kmsKeyArn
        }
    }
}

extension Amazon.S3.MetadataTableEncryptionConfiguration.SseAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws:kms": .awsKms
            case "AES256": .aes256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awsKms: "aws:kms"
        case .aes256: "AES256"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.MetadataTableEncryptionConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    sseAlgorithm: try XML.Member("SseAlgorithm", Amazon.S3.MetadataTableEncryptionConfiguration.SseAlgorithm.markup).required(in: xml),
                    kmsKeyArn: try XML.Member("KmsKeyArn", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("SseAlgorithm", Amazon.S3.MetadataTableEncryptionConfiguration.SseAlgorithm.markup).write(value.sseAlgorithm, into: &xml)
                try XML.Member("KmsKeyArn", String.markup).write(value.kmsKeyArn, into: &xml)
            }
        )
    }
}

extension Amazon.S3.MetadataTableEncryptionConfiguration {
    public enum SseAlgorithm: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case awsKms
        case aes256
        case other(String)
    }
}
