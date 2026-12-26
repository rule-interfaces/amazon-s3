public import XML

extension Amazon.S3 {
    public struct GetBucketWebsiteOutput: Hashable, Sendable, XML.Coded {
        public var redirectAllRequestsTo: Amazon.S3.RedirectAllRequestsTo?
        public var indexDocument: Amazon.S3.IndexDocument?
        public var errorDocument: Amazon.S3.ErrorDocument?
        public var routingRules: [Amazon.S3.RoutingRule]?

        public init(
            redirectAllRequestsTo: Amazon.S3.RedirectAllRequestsTo? = nil,
            indexDocument: Amazon.S3.IndexDocument? = nil,
            errorDocument: Amazon.S3.ErrorDocument? = nil,
            routingRules: [Amazon.S3.RoutingRule]? = nil
        ) {
            self.redirectAllRequestsTo = redirectAllRequestsTo
            self.indexDocument = indexDocument
            self.errorDocument = errorDocument
            self.routingRules = routingRules
        }
    }
}

extension Amazon.S3.GetBucketWebsiteOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    redirectAllRequestsTo: try XML.Member("RedirectAllRequestsTo", Amazon.S3.RedirectAllRequestsTo.markup).optional(in: xml),
                    indexDocument: try XML.Member("IndexDocument", Amazon.S3.IndexDocument.markup).optional(in: xml),
                    errorDocument: try XML.Member("ErrorDocument", Amazon.S3.ErrorDocument.markup).optional(in: xml),
                    routingRules: try XML.Member("RoutingRules", XML.Coder.list("RoutingRule", Amazon.S3.RoutingRule.markup)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("RedirectAllRequestsTo", Amazon.S3.RedirectAllRequestsTo.markup).write(value.redirectAllRequestsTo, into: &xml)
                try XML.Member("IndexDocument", Amazon.S3.IndexDocument.markup).write(value.indexDocument, into: &xml)
                try XML.Member("ErrorDocument", Amazon.S3.ErrorDocument.markup).write(value.errorDocument, into: &xml)
                try XML.Member("RoutingRules", XML.Coder.list("RoutingRule", Amazon.S3.RoutingRule.markup)).write(value.routingRules, into: &xml)
            }
        )
    }
}
