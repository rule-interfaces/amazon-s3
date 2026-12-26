public import XML

extension Amazon.S3 {
    public struct GetObjectAclOutput: Hashable, Sendable, XML.Coded {
        public var owner: Amazon.S3.Owner?
        public var grants: [Amazon.S3.Grant]?

        public init(owner: Amazon.S3.Owner? = nil, grants: [Amazon.S3.Grant]? = nil) {
            self.owner = owner
            self.grants = grants
        }
    }
}

extension Amazon.S3.GetObjectAclOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    owner: try XML.Member("Owner", Amazon.S3.Owner.markup).optional(in: xml),
                    grants: try XML.Member("AccessControlList", XML.Coder.list("Grant", Amazon.S3.Grant.markup)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Owner", Amazon.S3.Owner.markup).write(value.owner, into: &xml)
                try XML.Member("AccessControlList", XML.Coder.list("Grant", Amazon.S3.Grant.markup)).write(value.grants, into: &xml)
            }
        )
    }
}
