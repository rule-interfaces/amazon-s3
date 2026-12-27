import Form_IETF_RFC_4648
import Form_XML
public import IETF_RFC_4648
public import XML

extension Amazon.S3 {
    public struct RecordsEvent: Hashable, Sendable, XML.Coded {
        public var payload: IETF.RFC.`4648`.Base64.Bytes?

        public init(payload: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.payload = payload
        }
    }
}

extension Amazon.S3.RecordsEvent {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    payload: try XML.Member("Payload", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Payload", XML.Coder(form: IETF.RFC.`4648`.Base64.Bytes.self)).write(value.payload, into: &xml)
            }
        )
    }
}
