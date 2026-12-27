public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Amazon.S3 {
    public struct SessionCredentials: Hashable, Sendable, XML.Coded {
        public var accessKeyId: String
        public var secretAccessKey: String
        public var sessionToken: String
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(accessKeyId: String, secretAccessKey: String, sessionToken: String, expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.sessionToken = sessionToken
            self.expiration = expiration
        }
    }
}

extension Amazon.S3.SessionCredentials {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    accessKeyId: try XML.Member("AccessKeyId", String.markup).required(in: xml),
                    secretAccessKey: try XML.Member("SecretAccessKey", String.markup).required(in: xml),
                    sessionToken: try XML.Member("SessionToken", String.markup).required(in: xml),
                    expiration: try XML.Member("Expiration", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("AccessKeyId", String.markup).write(value.accessKeyId, into: &xml)
                try XML.Member("SecretAccessKey", String.markup).write(value.secretAccessKey, into: &xml)
                try XML.Member("SessionToken", String.markup).write(value.sessionToken, into: &xml)
                try XML.Member("Expiration", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.expiration, into: &xml)
            }
        )
    }
}

extension Amazon.S3.SessionCredentials: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessKeyId": accessKeyId as Any,
                "secretAccessKey": "hidden",
                "sessionToken": "hidden",
                "expiration": expiration as Any,
            ],
            displayStyle: .struct
        )
    }
}
