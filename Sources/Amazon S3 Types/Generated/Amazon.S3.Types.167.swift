public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Amazon.S3 {
    public struct RestoreStatus: Hashable, Sendable, XML.Coded {
        public var isRestoreInProgress: Bool?
        public var restoreExpiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(isRestoreInProgress: Bool? = nil, restoreExpiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.isRestoreInProgress = isRestoreInProgress
            self.restoreExpiryDate = restoreExpiryDate
        }
    }
}

extension Amazon.S3.RestoreStatus {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    isRestoreInProgress: try XML.Member("IsRestoreInProgress", Bool.markup).optional(in: xml),
                    restoreExpiryDate: try XML.Member("RestoreExpiryDate", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("IsRestoreInProgress", Bool.markup).write(value.isRestoreInProgress, into: &xml)
                try XML.Member("RestoreExpiryDate", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.restoreExpiryDate, into: &xml)
            }
        )
    }
}
