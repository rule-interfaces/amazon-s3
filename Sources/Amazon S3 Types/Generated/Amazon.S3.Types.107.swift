public import XML

extension Amazon.S3 {
    public struct DeletedObject: Hashable, Sendable, XML.Coded {
        public var key: String?
        public var versionId: String?
        public var deleteMarker: Bool?
        public var deleteMarkerVersionId: String?

        public init(key: String? = nil, versionId: String? = nil, deleteMarker: Bool? = nil, deleteMarkerVersionId: String? = nil) {
            self.key = key
            self.versionId = versionId
            self.deleteMarker = deleteMarker
            self.deleteMarkerVersionId = deleteMarkerVersionId
        }
    }
}

extension Amazon.S3.DeletedObject {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    key: try XML.Member("Key", String.markup).optional(in: xml),
                    versionId: try XML.Member("VersionId", String.markup).optional(in: xml),
                    deleteMarker: try XML.Member("DeleteMarker", Bool.markup).optional(in: xml),
                    deleteMarkerVersionId: try XML.Member("DeleteMarkerVersionId", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Key", String.markup).write(value.key, into: &xml)
                try XML.Member("VersionId", String.markup).write(value.versionId, into: &xml)
                try XML.Member("DeleteMarker", Bool.markup).write(value.deleteMarker, into: &xml)
                try XML.Member("DeleteMarkerVersionId", String.markup).write(value.deleteMarkerVersionId, into: &xml)
            }
        )
    }
}
