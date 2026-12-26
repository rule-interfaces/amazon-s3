public import XML

extension Amazon.S3 {
    public enum ObjectEncryption: Hashable, Sendable, XML.Coded {
        indirect case ssekms(Amazon.S3.SSEKMSEncryption)
        case other(XML)
    }
}

extension Amazon.S3.ObjectEncryption {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                if let value = try XML.Member("SSE-KMS", Amazon.S3.SSEKMSEncryption.markup).optional(in: xml) { return .ssekms(value) }
                return .other(xml)
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                switch value {
                case .ssekms(let value): try XML.Member("SSE-KMS", Amazon.S3.SSEKMSEncryption.markup).write(value, into: &xml)
                case .other(let value): try XML.markup.write(value, &xml)
                }
            }
        )
    }
}
