public import XML

extension Amazon.S3 {
    public struct LambdaFunctionConfiguration: Hashable, Sendable, XML.Coded {
        public var lambdaFunctionArn: String
        public var events: [Amazon.S3.LambdaFunctionConfiguration.Events]
        public var id: String?
        public var filter: Amazon.S3.NotificationConfigurationFilter?

        public init(lambdaFunctionArn: String, events: [Amazon.S3.LambdaFunctionConfiguration.Events], id: String? = nil, filter: Amazon.S3.NotificationConfigurationFilter? = nil) {
            self.lambdaFunctionArn = lambdaFunctionArn
            self.events = events
            self.id = id
            self.filter = filter
        }
    }
}

extension Amazon.S3.LambdaFunctionConfiguration.Events {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "s3:ReducedRedundancyLostObject": .s3ReducedRedundancyLostObject
            case "s3:ObjectCreated:*": .s3ObjectCreated
            case "s3:ObjectCreated:Put": .s3ObjectCreatedPut
            case "s3:ObjectCreated:Post": .s3ObjectCreatedPost
            case "s3:ObjectCreated:Copy": .s3ObjectCreatedCopy
            case "s3:ObjectCreated:CompleteMultipartUpload": .s3ObjectCreatedCompleteMultipartUpload
            case "s3:ObjectRemoved:*": .s3ObjectRemoved
            case "s3:ObjectRemoved:Delete": .s3ObjectRemovedDelete
            case "s3:ObjectRemoved:DeleteMarkerCreated": .s3ObjectRemovedDeleteMarkerCreated
            case "s3:ObjectRestore:*": .s3ObjectRestore
            case "s3:ObjectRestore:Post": .s3ObjectRestorePost
            case "s3:ObjectRestore:Completed": .s3ObjectRestoreCompleted
            case "s3:Replication:*": .s3Replication
            case "s3:Replication:OperationFailedReplication": .s3ReplicationOperationFailedReplication
            case "s3:Replication:OperationNotTracked": .s3ReplicationOperationNotTracked
            case "s3:Replication:OperationMissedThreshold": .s3ReplicationOperationMissedThreshold
            case "s3:Replication:OperationReplicatedAfterThreshold": .s3ReplicationOperationReplicatedAfterThreshold
            case "s3:ObjectRestore:Delete": .s3ObjectRestoreDelete
            case "s3:LifecycleTransition": .s3LifecycleTransition
            case "s3:IntelligentTiering": .s3IntelligentTiering
            case "s3:ObjectAcl:Put": .s3ObjectAclPut
            case "s3:LifecycleExpiration:*": .s3LifecycleExpiration
            case "s3:LifecycleExpiration:Delete": .s3LifecycleExpirationDelete
            case "s3:LifecycleExpiration:DeleteMarkerCreated": .s3LifecycleExpirationDeleteMarkerCreated
            case "s3:ObjectTagging:*": .s3ObjectTagging
            case "s3:ObjectTagging:Put": .s3ObjectTaggingPut
            case "s3:ObjectTagging:Delete": .s3ObjectTaggingDelete
            case "s3:ObjectAnnotation:*": .s3ObjectAnnotation
            case "s3:ObjectAnnotation:Put": .s3ObjectAnnotationPut
            case "s3:ObjectAnnotation:Delete": .s3ObjectAnnotationDelete
            case "s3:ObjectRetention:Put": .s3ObjectRetentionPut
            case "s3:MultipartUpload:*": .s3MultipartUpload
            case "s3:MultipartUpload:PartUploaded": .s3MultipartUploadPartUploaded
            case "s3:MultipartUpload:PartCopied": .s3MultipartUploadPartCopied
            case "s3:MultipartUpload:Aborted": .s3MultipartUploadAborted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s3ReducedRedundancyLostObject: "s3:ReducedRedundancyLostObject"
        case .s3ObjectCreated: "s3:ObjectCreated:*"
        case .s3ObjectCreatedPut: "s3:ObjectCreated:Put"
        case .s3ObjectCreatedPost: "s3:ObjectCreated:Post"
        case .s3ObjectCreatedCopy: "s3:ObjectCreated:Copy"
        case .s3ObjectCreatedCompleteMultipartUpload: "s3:ObjectCreated:CompleteMultipartUpload"
        case .s3ObjectRemoved: "s3:ObjectRemoved:*"
        case .s3ObjectRemovedDelete: "s3:ObjectRemoved:Delete"
        case .s3ObjectRemovedDeleteMarkerCreated: "s3:ObjectRemoved:DeleteMarkerCreated"
        case .s3ObjectRestore: "s3:ObjectRestore:*"
        case .s3ObjectRestorePost: "s3:ObjectRestore:Post"
        case .s3ObjectRestoreCompleted: "s3:ObjectRestore:Completed"
        case .s3Replication: "s3:Replication:*"
        case .s3ReplicationOperationFailedReplication: "s3:Replication:OperationFailedReplication"
        case .s3ReplicationOperationNotTracked: "s3:Replication:OperationNotTracked"
        case .s3ReplicationOperationMissedThreshold: "s3:Replication:OperationMissedThreshold"
        case .s3ReplicationOperationReplicatedAfterThreshold: "s3:Replication:OperationReplicatedAfterThreshold"
        case .s3ObjectRestoreDelete: "s3:ObjectRestore:Delete"
        case .s3LifecycleTransition: "s3:LifecycleTransition"
        case .s3IntelligentTiering: "s3:IntelligentTiering"
        case .s3ObjectAclPut: "s3:ObjectAcl:Put"
        case .s3LifecycleExpiration: "s3:LifecycleExpiration:*"
        case .s3LifecycleExpirationDelete: "s3:LifecycleExpiration:Delete"
        case .s3LifecycleExpirationDeleteMarkerCreated: "s3:LifecycleExpiration:DeleteMarkerCreated"
        case .s3ObjectTagging: "s3:ObjectTagging:*"
        case .s3ObjectTaggingPut: "s3:ObjectTagging:Put"
        case .s3ObjectTaggingDelete: "s3:ObjectTagging:Delete"
        case .s3ObjectAnnotation: "s3:ObjectAnnotation:*"
        case .s3ObjectAnnotationPut: "s3:ObjectAnnotation:Put"
        case .s3ObjectAnnotationDelete: "s3:ObjectAnnotation:Delete"
        case .s3ObjectRetentionPut: "s3:ObjectRetention:Put"
        case .s3MultipartUpload: "s3:MultipartUpload:*"
        case .s3MultipartUploadPartUploaded: "s3:MultipartUpload:PartUploaded"
        case .s3MultipartUploadPartCopied: "s3:MultipartUpload:PartCopied"
        case .s3MultipartUploadAborted: "s3:MultipartUpload:Aborted"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.LambdaFunctionConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    lambdaFunctionArn: try XML.Member("CloudFunction", String.markup).required(in: xml),
                    events: try XML.Member(each: "Event", Amazon.S3.LambdaFunctionConfiguration.Events.markup).required(in: xml),
                    id: try XML.Member("Id", String.markup).optional(in: xml),
                    filter: try XML.Member("Filter", Amazon.S3.NotificationConfigurationFilter.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Id", String.markup).write(value.id, into: &xml)
                try XML.Member("CloudFunction", String.markup).write(value.lambdaFunctionArn, into: &xml)
                try XML.Member(each: "Event", Amazon.S3.LambdaFunctionConfiguration.Events.markup).write(value.events, into: &xml)
                try XML.Member("Filter", Amazon.S3.NotificationConfigurationFilter.markup).write(value.filter, into: &xml)
            }
        )
    }
}

extension Amazon.S3.LambdaFunctionConfiguration {
    public enum Events: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case s3ReducedRedundancyLostObject
        case s3ObjectCreated
        case s3ObjectCreatedPut
        case s3ObjectCreatedPost
        case s3ObjectCreatedCopy
        case s3ObjectCreatedCompleteMultipartUpload
        case s3ObjectRemoved
        case s3ObjectRemovedDelete
        case s3ObjectRemovedDeleteMarkerCreated
        case s3ObjectRestore
        case s3ObjectRestorePost
        case s3ObjectRestoreCompleted
        case s3Replication
        case s3ReplicationOperationFailedReplication
        case s3ReplicationOperationNotTracked
        case s3ReplicationOperationMissedThreshold
        case s3ReplicationOperationReplicatedAfterThreshold
        case s3ObjectRestoreDelete
        case s3LifecycleTransition
        case s3IntelligentTiering
        case s3ObjectAclPut
        case s3LifecycleExpiration
        case s3LifecycleExpirationDelete
        case s3LifecycleExpirationDeleteMarkerCreated
        case s3ObjectTagging
        case s3ObjectTaggingPut
        case s3ObjectTaggingDelete
        case s3ObjectAnnotation
        case s3ObjectAnnotationPut
        case s3ObjectAnnotationDelete
        case s3ObjectRetentionPut
        case s3MultipartUpload
        case s3MultipartUploadPartUploaded
        case s3MultipartUploadPartCopied
        case s3MultipartUploadAborted
        case other(String)
    }
}
