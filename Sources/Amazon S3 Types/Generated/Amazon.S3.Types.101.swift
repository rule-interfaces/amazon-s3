public import XML

extension Amazon.S3 {
    public struct SourceSelectionCriteria: Hashable, Sendable, XML.Coded {
        public var sseKmsEncryptedObjects: Amazon.S3.SseKmsEncryptedObjects?
        public var replicaModifications: Amazon.S3.ReplicaModifications?

        public init(sseKmsEncryptedObjects: Amazon.S3.SseKmsEncryptedObjects? = nil, replicaModifications: Amazon.S3.ReplicaModifications? = nil) {
            self.sseKmsEncryptedObjects = sseKmsEncryptedObjects
            self.replicaModifications = replicaModifications
        }
    }
}

extension Amazon.S3.SourceSelectionCriteria {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    sseKmsEncryptedObjects: try XML.Member("SseKmsEncryptedObjects", Amazon.S3.SseKmsEncryptedObjects.markup).optional(in: xml),
                    replicaModifications: try XML.Member("ReplicaModifications", Amazon.S3.ReplicaModifications.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("SseKmsEncryptedObjects", Amazon.S3.SseKmsEncryptedObjects.markup).write(value.sseKmsEncryptedObjects, into: &xml)
                try XML.Member("ReplicaModifications", Amazon.S3.ReplicaModifications.markup).write(value.replicaModifications, into: &xml)
            }
        )
    }
}
