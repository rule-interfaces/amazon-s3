public import XML

extension Amazon.S3 {
    public struct Encryption: Hashable, Sendable, XML.Coded {
        public var encryptionType: Amazon.S3.Encryption.EncryptionType
        public var kmsKeyId: String?
        public var kmsContext: String?

        public init(encryptionType: Amazon.S3.Encryption.EncryptionType, kmsKeyId: String? = nil, kmsContext: String? = nil) {
            self.encryptionType = encryptionType
            self.kmsKeyId = kmsKeyId
            self.kmsContext = kmsContext
        }
    }
}

extension Amazon.S3.Encryption.EncryptionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:fsx": .awsFsx
            case "aws:backup": .awsBackup
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsFsx: "aws:fsx"
        case .awsBackup: "aws:backup"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.Encryption {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    encryptionType: try XML.Member("EncryptionType", Amazon.S3.Encryption.EncryptionType.markup).required(in: xml),
                    kmsKeyId: try XML.Member("KMSKeyId", String.markup).optional(in: xml),
                    kmsContext: try XML.Member("KMSContext", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("EncryptionType", Amazon.S3.Encryption.EncryptionType.markup).write(value.encryptionType, into: &xml)
                try XML.Member("KMSKeyId", String.markup).write(value.kmsKeyId, into: &xml)
                try XML.Member("KMSContext", String.markup).write(value.kmsContext, into: &xml)
            }
        )
    }
}

extension Amazon.S3.Encryption {
    public enum EncryptionType: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension Amazon.S3.Encryption: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "encryptionType": encryptionType as Any,
                "kmsKeyId": kmsKeyId.map { _ in "hidden" } as Any,
                "kmsContext": kmsContext as Any,
            ],
            displayStyle: .struct
        )
    }
}
