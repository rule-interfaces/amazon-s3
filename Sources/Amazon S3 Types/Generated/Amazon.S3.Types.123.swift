public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Amazon.S3 {
    public struct DeleteMarkerEntry: Hashable, Sendable, XML.Coded {
        public var owner: Amazon.S3.Owner?
        public var key: String?
        public var versionId: String?
        public var isLatest: Bool?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(owner: Amazon.S3.Owner? = nil, key: String? = nil, versionId: String? = nil, isLatest: Bool? = nil, lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.owner = owner
            self.key = key
            self.versionId = versionId
            self.isLatest = isLatest
            self.lastModified = lastModified
        }
    }
}

extension Amazon.S3.DeleteMarkerEntry {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    owner: try XML.Member("Owner", Amazon.S3.Owner.markup).optional(in: xml),
                    key: try XML.Member("Key", String.markup).optional(in: xml),
                    versionId: try XML.Member("VersionId", String.markup).optional(in: xml),
                    isLatest: try XML.Member("IsLatest", Bool.markup).optional(in: xml),
                    lastModified: try XML.Member("LastModified", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Owner", Amazon.S3.Owner.markup).write(value.owner, into: &xml)
                try XML.Member("Key", String.markup).write(value.key, into: &xml)
                try XML.Member("VersionId", String.markup).write(value.versionId, into: &xml)
                try XML.Member("IsLatest", Bool.markup).write(value.isLatest, into: &xml)
                try XML.Member("LastModified", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.lastModified, into: &xml)
            }
        )
    }
}
