public import XML

extension Amazon.S3 {
    public struct Progress: Hashable, Sendable, XML.Coded {
        public var bytesScanned: Int64?
        public var bytesProcessed: Int64?
        public var bytesReturned: Int64?

        public init(bytesScanned: Int64? = nil, bytesProcessed: Int64? = nil, bytesReturned: Int64? = nil) {
            self.bytesScanned = bytesScanned
            self.bytesProcessed = bytesProcessed
            self.bytesReturned = bytesReturned
        }
    }
}

extension Amazon.S3.Progress {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    bytesScanned: try XML.Member("BytesScanned", Int64.markup).optional(in: xml),
                    bytesProcessed: try XML.Member("BytesProcessed", Int64.markup).optional(in: xml),
                    bytesReturned: try XML.Member("BytesReturned", Int64.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("BytesScanned", Int64.markup).write(value.bytesScanned, into: &xml)
                try XML.Member("BytesProcessed", Int64.markup).write(value.bytesProcessed, into: &xml)
                try XML.Member("BytesReturned", Int64.markup).write(value.bytesReturned, into: &xml)
            }
        )
    }
}
