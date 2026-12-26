public import XML

extension Amazon.S3 {
    public struct ServerSideEncryptionByDefault: Hashable, Sendable, XML.Coded {
        public var sseAlgorithm: Amazon.S3.ServerSideEncryptionByDefault.SSEAlgorithm
        public var kmsMasterKeyId: String?

        public init(sseAlgorithm: Amazon.S3.ServerSideEncryptionByDefault.SSEAlgorithm, kmsMasterKeyId: String? = nil) {
            self.sseAlgorithm = sseAlgorithm
            self.kmsMasterKeyId = kmsMasterKeyId
        }
    }
}

extension Amazon.S3.ServerSideEncryptionByDefault.SSEAlgorithm {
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

extension Amazon.S3.ServerSideEncryptionByDefault {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    sseAlgorithm: try XML.Member("SSEAlgorithm", Amazon.S3.ServerSideEncryptionByDefault.SSEAlgorithm.markup).required(in: xml),
                    kmsMasterKeyId: try XML.Member("KMSMasterKeyID", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("SSEAlgorithm", Amazon.S3.ServerSideEncryptionByDefault.SSEAlgorithm.markup).write(value.sseAlgorithm, into: &xml)
                try XML.Member("KMSMasterKeyID", String.markup).write(value.kmsMasterKeyId, into: &xml)
            }
        )
    }
}

extension Amazon.S3.ServerSideEncryptionByDefault {
    public enum SSEAlgorithm: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsFsx
        case awsBackup
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension Amazon.S3.ServerSideEncryptionByDefault: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "sseAlgorithm": sseAlgorithm as Any,
                "kmsMasterKeyId": kmsMasterKeyId.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
