public import XML

extension Amazon.S3 {
    public struct GetObjectAttributesParts: Hashable, Sendable, XML.Coded {
        public var totalPartsCount: Int32?
        public var partNumberMarker: String?
        public var nextPartNumberMarker: String?
        public var maxParts: Int32?
        public var isTruncated: Bool?
        public var parts: [Amazon.S3.ObjectPart]?

        public init(
            totalPartsCount: Int32? = nil,
            partNumberMarker: String? = nil,
            nextPartNumberMarker: String? = nil,
            maxParts: Int32? = nil,
            isTruncated: Bool? = nil,
            parts: [Amazon.S3.ObjectPart]? = nil
        ) {
            self.totalPartsCount = totalPartsCount
            self.partNumberMarker = partNumberMarker
            self.nextPartNumberMarker = nextPartNumberMarker
            self.maxParts = maxParts
            self.isTruncated = isTruncated
            self.parts = parts
        }
    }
}

extension Amazon.S3.GetObjectAttributesParts {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    totalPartsCount: try XML.Member("PartsCount", Int32.markup).optional(in: xml),
                    partNumberMarker: try XML.Member("PartNumberMarker", String.markup).optional(in: xml),
                    nextPartNumberMarker: try XML.Member("NextPartNumberMarker", String.markup).optional(in: xml),
                    maxParts: try XML.Member("MaxParts", Int32.markup).optional(in: xml),
                    isTruncated: try XML.Member("IsTruncated", Bool.markup).optional(in: xml),
                    parts: try XML.Member(each: "Part", Amazon.S3.ObjectPart.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("PartsCount", Int32.markup).write(value.totalPartsCount, into: &xml)
                try XML.Member("PartNumberMarker", String.markup).write(value.partNumberMarker, into: &xml)
                try XML.Member("NextPartNumberMarker", String.markup).write(value.nextPartNumberMarker, into: &xml)
                try XML.Member("MaxParts", Int32.markup).write(value.maxParts, into: &xml)
                try XML.Member("IsTruncated", Bool.markup).write(value.isTruncated, into: &xml)
                try XML.Member(each: "Part", Amazon.S3.ObjectPart.markup).write(value.parts, into: &xml)
            }
        )
    }
}
