public import XML

extension Amazon.S3 {
    public struct ListObjectAnnotationsOutput: Hashable, Sendable, XML.Coded {
        public var annotations: [Amazon.S3.AnnotationEntry]?
        public var bucket: String?
        public var key: String?
        public var annotationPrefix: String?
        public var maxAnnotationResults: Int32?
        public var annotationCount: Int32?
        public var continuationToken: String?
        public var nextContinuationToken: String?

        public init(
            annotations: [Amazon.S3.AnnotationEntry]? = nil,
            bucket: String? = nil,
            key: String? = nil,
            annotationPrefix: String? = nil,
            maxAnnotationResults: Int32? = nil,
            annotationCount: Int32? = nil,
            continuationToken: String? = nil,
            nextContinuationToken: String? = nil
        ) {
            self.annotations = annotations
            self.bucket = bucket
            self.key = key
            self.annotationPrefix = annotationPrefix
            self.maxAnnotationResults = maxAnnotationResults
            self.annotationCount = annotationCount
            self.continuationToken = continuationToken
            self.nextContinuationToken = nextContinuationToken
        }
    }
}

extension Amazon.S3.ListObjectAnnotationsOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    annotations: try XML.Member("Annotations", XML.Coder.list("AnnotationEntry", Amazon.S3.AnnotationEntry.markup)).optional(in: xml),
                    bucket: try XML.Member("Bucket", String.markup).optional(in: xml),
                    key: try XML.Member("Key", String.markup).optional(in: xml),
                    annotationPrefix: try XML.Member("AnnotationPrefix", String.markup).optional(in: xml),
                    maxAnnotationResults: try XML.Member("MaxAnnotationResults", Int32.markup).optional(in: xml),
                    annotationCount: try XML.Member("AnnotationCount", Int32.markup).optional(in: xml),
                    continuationToken: try XML.Member("ContinuationToken", String.markup).optional(in: xml),
                    nextContinuationToken: try XML.Member("NextContinuationToken", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Annotations", XML.Coder.list("AnnotationEntry", Amazon.S3.AnnotationEntry.markup)).write(value.annotations, into: &xml)
                try XML.Member("Bucket", String.markup).write(value.bucket, into: &xml)
                try XML.Member("Key", String.markup).write(value.key, into: &xml)
                try XML.Member("AnnotationPrefix", String.markup).write(value.annotationPrefix, into: &xml)
                try XML.Member("MaxAnnotationResults", Int32.markup).write(value.maxAnnotationResults, into: &xml)
                try XML.Member("AnnotationCount", Int32.markup).write(value.annotationCount, into: &xml)
                try XML.Member("ContinuationToken", String.markup).write(value.continuationToken, into: &xml)
                try XML.Member("NextContinuationToken", String.markup).write(value.nextContinuationToken, into: &xml)
            }
        )
    }
}
