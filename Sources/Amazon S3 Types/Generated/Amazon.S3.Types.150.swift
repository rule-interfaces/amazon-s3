public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Amazon.S3 {
    public struct Transition: Hashable, Sendable, XML.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var days: Int32?
        public var storageClass: Amazon.S3.Transition.StorageClass?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, days: Int32? = nil, storageClass: Amazon.S3.Transition.StorageClass? = nil) {
            self.date = date
            self.days = days
            self.storageClass = storageClass
        }
    }
}

extension Amazon.S3.Transition.StorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLACIER": .glacier
            case "STANDARD_IA": .standardIa
            case "ONEZONE_IA": .onezoneIa
            case "INTELLIGENT_TIERING": .intelligentTiering
            case "DEEP_ARCHIVE": .deepArchive
            case "GLACIER_IR": .glacierIr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .glacier: "GLACIER"
        case .standardIa: "STANDARD_IA"
        case .onezoneIa: "ONEZONE_IA"
        case .intelligentTiering: "INTELLIGENT_TIERING"
        case .deepArchive: "DEEP_ARCHIVE"
        case .glacierIr: "GLACIER_IR"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.Transition {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    date: try XML.Member("Date", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml),
                    days: try XML.Member("Days", Int32.markup).optional(in: xml),
                    storageClass: try XML.Member("StorageClass", Amazon.S3.Transition.StorageClass.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Date", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.date, into: &xml)
                try XML.Member("Days", Int32.markup).write(value.days, into: &xml)
                try XML.Member("StorageClass", Amazon.S3.Transition.StorageClass.markup).write(value.storageClass, into: &xml)
            }
        )
    }
}

extension Amazon.S3.Transition {
    public enum StorageClass: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case glacier
        case standardIa
        case onezoneIa
        case intelligentTiering
        case deepArchive
        case glacierIr
        case other(String)
    }
}
