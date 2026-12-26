public import XML

extension Amazon.S3 {
    public struct SSEKMS: Hashable, Sendable, XML.Coded {
        public var keyId: String

        public init(keyId: String) {
            self.keyId = keyId
        }
    }
}

extension Amazon.S3.SSEKMS {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    keyId: try XML.Member("KeyId", String.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("KeyId", String.markup).write(value.keyId, into: &xml)
            }
        )
    }
}

extension Amazon.S3.SSEKMS: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "keyId": "hidden"
            ],
            displayStyle: .struct
        )
    }
}
