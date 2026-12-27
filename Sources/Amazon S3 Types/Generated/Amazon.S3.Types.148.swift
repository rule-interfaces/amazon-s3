public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Amazon.S3 {
    public struct LifecycleExpiration: Hashable, Sendable, XML.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var days: Int32?
        public var expiredObjectDeleteMarker: Bool?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, days: Int32? = nil, expiredObjectDeleteMarker: Bool? = nil) {
            self.date = date
            self.days = days
            self.expiredObjectDeleteMarker = expiredObjectDeleteMarker
        }
    }
}

extension Amazon.S3.LifecycleExpiration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    date: try XML.Member("Date", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml),
                    days: try XML.Member("Days", Int32.markup).optional(in: xml),
                    expiredObjectDeleteMarker: try XML.Member("ExpiredObjectDeleteMarker", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Date", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.date, into: &xml)
                try XML.Member("Days", Int32.markup).write(value.days, into: &xml)
                try XML.Member("ExpiredObjectDeleteMarker", Bool.markup).write(value.expiredObjectDeleteMarker, into: &xml)
            }
        )
    }
}
