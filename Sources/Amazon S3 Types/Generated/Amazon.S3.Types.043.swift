public import XML

extension Amazon.S3 {
    public struct AccessControlPolicy: Hashable, Sendable, XML.Coded {
        public var grants: [Amazon.S3.Grant]?
        public var owner: Amazon.S3.Owner?

        public init(grants: [Amazon.S3.Grant]? = nil, owner: Amazon.S3.Owner? = nil) {
            self.grants = grants
            self.owner = owner
        }
    }
}

extension Amazon.S3.AccessControlPolicy {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    grants: try XML.Member("AccessControlList", XML.Coder.list("Grant", Amazon.S3.Grant.markup)).optional(in: xml),
                    owner: try XML.Member("Owner", Amazon.S3.Owner.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("AccessControlList", XML.Coder.list("Grant", Amazon.S3.Grant.markup)).write(value.grants, into: &xml)
                try XML.Member("Owner", Amazon.S3.Owner.markup).write(value.owner, into: &xml)
            }
        )
    }
}
