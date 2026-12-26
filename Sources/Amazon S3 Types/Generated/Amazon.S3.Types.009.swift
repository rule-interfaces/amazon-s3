public import XML

extension Amazon.S3 {
    public struct CreateSessionOutput: Hashable, Sendable, XML.Coded {
        public var credentials: Amazon.S3.SessionCredentials

        public init(credentials: Amazon.S3.SessionCredentials) {
            self.credentials = credentials
        }
    }
}

extension Amazon.S3.CreateSessionOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    credentials: try XML.Member("Credentials", Amazon.S3.SessionCredentials.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Credentials", Amazon.S3.SessionCredentials.markup).write(value.credentials, into: &xml)
            }
        )
    }
}
