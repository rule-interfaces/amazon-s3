public import XML

extension Amazon.S3 {
    public struct ListObjectVersionsOutput: Hashable, Sendable, XML.Coded {
        public var isTruncated: Bool?
        public var keyMarker: String?
        public var versionIdMarker: String?
        public var nextKeyMarker: String?
        public var nextVersionIdMarker: String?
        public var versions: [Amazon.S3.ObjectVersion]?
        public var deleteMarkers: [Amazon.S3.DeleteMarkerEntry]?
        public var name: String?
        public var prefix: String?
        public var delimiter: String?
        public var maxKeys: Int32?
        public var commonPrefixes: [Amazon.S3.CommonPrefix]?
        public var encodingType: String?

        public init(
            isTruncated: Bool? = nil,
            keyMarker: String? = nil,
            versionIdMarker: String? = nil,
            nextKeyMarker: String? = nil,
            nextVersionIdMarker: String? = nil,
            versions: [Amazon.S3.ObjectVersion]? = nil,
            deleteMarkers: [Amazon.S3.DeleteMarkerEntry]? = nil,
            name: String? = nil,
            prefix: String? = nil,
            delimiter: String? = nil,
            maxKeys: Int32? = nil,
            commonPrefixes: [Amazon.S3.CommonPrefix]? = nil,
            encodingType: String? = nil
        ) {
            self.isTruncated = isTruncated
            self.keyMarker = keyMarker
            self.versionIdMarker = versionIdMarker
            self.nextKeyMarker = nextKeyMarker
            self.nextVersionIdMarker = nextVersionIdMarker
            self.versions = versions
            self.deleteMarkers = deleteMarkers
            self.name = name
            self.prefix = prefix
            self.delimiter = delimiter
            self.maxKeys = maxKeys
            self.commonPrefixes = commonPrefixes
            self.encodingType = encodingType
        }
    }
}

extension Amazon.S3.ListObjectVersionsOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    isTruncated: try XML.Member("IsTruncated", Bool.markup).optional(in: xml),
                    keyMarker: try XML.Member("KeyMarker", String.markup).optional(in: xml),
                    versionIdMarker: try XML.Member("VersionIdMarker", String.markup).optional(in: xml),
                    nextKeyMarker: try XML.Member("NextKeyMarker", String.markup).optional(in: xml),
                    nextVersionIdMarker: try XML.Member("NextVersionIdMarker", String.markup).optional(in: xml),
                    versions: try XML.Member(each: "Version", Amazon.S3.ObjectVersion.markup).optional(in: xml),
                    deleteMarkers: try XML.Member(each: "DeleteMarker", Amazon.S3.DeleteMarkerEntry.markup).optional(in: xml),
                    name: try XML.Member("Name", String.markup).optional(in: xml),
                    prefix: try XML.Member("Prefix", String.markup).optional(in: xml),
                    delimiter: try XML.Member("Delimiter", String.markup).optional(in: xml),
                    maxKeys: try XML.Member("MaxKeys", Int32.markup).optional(in: xml),
                    commonPrefixes: try XML.Member(each: "CommonPrefixes", Amazon.S3.CommonPrefix.markup).optional(in: xml),
                    encodingType: try XML.Member("EncodingType", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("IsTruncated", Bool.markup).write(value.isTruncated, into: &xml)
                try XML.Member("KeyMarker", String.markup).write(value.keyMarker, into: &xml)
                try XML.Member("VersionIdMarker", String.markup).write(value.versionIdMarker, into: &xml)
                try XML.Member("NextKeyMarker", String.markup).write(value.nextKeyMarker, into: &xml)
                try XML.Member("NextVersionIdMarker", String.markup).write(value.nextVersionIdMarker, into: &xml)
                try XML.Member(each: "Version", Amazon.S3.ObjectVersion.markup).write(value.versions, into: &xml)
                try XML.Member(each: "DeleteMarker", Amazon.S3.DeleteMarkerEntry.markup).write(value.deleteMarkers, into: &xml)
                try XML.Member("Name", String.markup).write(value.name, into: &xml)
                try XML.Member("Prefix", String.markup).write(value.prefix, into: &xml)
                try XML.Member("Delimiter", String.markup).write(value.delimiter, into: &xml)
                try XML.Member("MaxKeys", Int32.markup).write(value.maxKeys, into: &xml)
                try XML.Member(each: "CommonPrefixes", Amazon.S3.CommonPrefix.markup).write(value.commonPrefixes, into: &xml)
                try XML.Member("EncodingType", String.markup).write(value.encodingType, into: &xml)
            }
        )
    }
}
