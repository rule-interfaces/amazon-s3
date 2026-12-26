public import XML

extension Amazon.S3 {
    public struct ScanRange: Hashable, Sendable, XML.Coded {
        public var start: Int64?
        public var end: Int64?

        public init(start: Int64? = nil, end: Int64? = nil) {
            self.start = start
            self.end = end
        }
    }
}

extension Amazon.S3.ScanRange {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    start: try XML.Member("Start", Int64.markup).optional(in: xml),
                    end: try XML.Member("End", Int64.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Start", Int64.markup).write(value.start, into: &xml)
                try XML.Member("End", Int64.markup).write(value.end, into: &xml)
            }
        )
    }
}
