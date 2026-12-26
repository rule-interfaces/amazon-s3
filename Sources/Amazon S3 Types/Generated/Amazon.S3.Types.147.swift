public import XML

extension Amazon.S3 {
    public struct InventoryEncryption: Hashable, Sendable, XML.Coded {
        public var sses3: XML?
        public var ssekms: Amazon.S3.SSEKMS?

        public init(sses3: XML? = nil, ssekms: Amazon.S3.SSEKMS? = nil) {
            self.sses3 = sses3
            self.ssekms = ssekms
        }
    }
}

extension Amazon.S3.InventoryEncryption {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    sses3: try XML.Member("SSE-S3", XML.markup).optional(in: xml),
                    ssekms: try XML.Member("SSE-KMS", Amazon.S3.SSEKMS.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("SSE-S3", XML.markup).write(value.sses3, into: &xml)
                try XML.Member("SSE-KMS", Amazon.S3.SSEKMS.markup).write(value.ssekms, into: &xml)
            }
        )
    }
}
