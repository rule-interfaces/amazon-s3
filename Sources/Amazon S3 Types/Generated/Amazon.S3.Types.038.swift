public import XML

extension Amazon.S3 {
    public struct DeleteObjectsOutput: Hashable, Sendable, XML.Coded {
        public var deleted: [Amazon.S3.DeletedObject]?
        public var errors: [Amazon.S3.Error]?

        public init(deleted: [Amazon.S3.DeletedObject]? = nil, errors: [Amazon.S3.Error]? = nil) {
            self.deleted = deleted
            self.errors = errors
        }
    }
}

extension Amazon.S3.DeleteObjectsOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    deleted: try XML.Member(each: "Deleted", Amazon.S3.DeletedObject.markup).optional(in: xml),
                    errors: try XML.Member(each: "Error", Amazon.S3.Error.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "Deleted", Amazon.S3.DeletedObject.markup).write(value.deleted, into: &xml)
                try XML.Member(each: "Error", Amazon.S3.Error.markup).write(value.errors, into: &xml)
            }
        )
    }
}
