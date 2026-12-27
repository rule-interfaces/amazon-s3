public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Amazon.S3 {
    public struct Bucket: Hashable, Sendable, XML.Coded {
        public var name: String?
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var bucketRegion: String?
        public var bucketArn: String?

        public init(name: String? = nil, creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, bucketRegion: String? = nil, bucketArn: String? = nil) {
            self.name = name
            self.creationDate = creationDate
            self.bucketRegion = bucketRegion
            self.bucketArn = bucketArn
        }
    }
}

extension Amazon.S3.Bucket {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    name: try XML.Member("Name", String.markup).optional(in: xml),
                    creationDate: try XML.Member("CreationDate", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml),
                    bucketRegion: try XML.Member("BucketRegion", String.markup).optional(in: xml),
                    bucketArn: try XML.Member("BucketArn", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Name", String.markup).write(value.name, into: &xml)
                try XML.Member("CreationDate", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.creationDate, into: &xml)
                try XML.Member("BucketRegion", String.markup).write(value.bucketRegion, into: &xml)
                try XML.Member("BucketArn", String.markup).write(value.bucketArn, into: &xml)
            }
        )
    }
}
