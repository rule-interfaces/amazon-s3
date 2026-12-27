public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Amazon.S3 {
    public struct AnnotationEntry: Hashable, Sendable, XML.Coded {
        public var annotationName: String
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var size: Int64
        public var eTag: String?
        public var checksumAlgorithm: [Amazon.S3.AnnotationEntry.ChecksumAlgorithm]?
        public var replicationStatus: Amazon.S3.AnnotationEntry.ReplicationStatus?

        public init(
            annotationName: String,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            size: Int64,
            eTag: String? = nil,
            checksumAlgorithm: [Amazon.S3.AnnotationEntry.ChecksumAlgorithm]? = nil,
            replicationStatus: Amazon.S3.AnnotationEntry.ReplicationStatus? = nil
        ) {
            self.annotationName = annotationName
            self.lastModified = lastModified
            self.size = size
            self.eTag = eTag
            self.checksumAlgorithm = checksumAlgorithm
            self.replicationStatus = replicationStatus
        }
    }
}

extension Amazon.S3.AnnotationEntry.ChecksumAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CRC32": .crc32
            case "CRC32C": .crc32c
            case "SHA1": .sha1
            case "SHA256": .sha256
            case "CRC64NVME": .crc64nvme
            case "SHA512": .sha512
            case "MD5": .md5
            case "XXHASH64": .xxhash64
            case "XXHASH3": .xxhash3
            case "XXHASH128": .xxhash128
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crc32: "CRC32"
        case .crc32c: "CRC32C"
        case .sha1: "SHA1"
        case .sha256: "SHA256"
        case .crc64nvme: "CRC64NVME"
        case .sha512: "SHA512"
        case .md5: "MD5"
        case .xxhash64: "XXHASH64"
        case .xxhash3: "XXHASH3"
        case .xxhash128: "XXHASH128"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.AnnotationEntry.ReplicationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETE": .complete
            case "PENDING": .pending
            case "FAILED": .failed
            case "REPLICA": .replica
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "COMPLETE"
        case .pending: "PENDING"
        case .failed: "FAILED"
        case .replica: "REPLICA"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.AnnotationEntry {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    annotationName: try XML.Member("AnnotationName", String.markup).required(in: xml),
                    lastModified: try XML.Member("LastModified", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).required(in: xml),
                    size: try XML.Member("Size", Int64.markup).required(in: xml),
                    eTag: try XML.Member("ETag", String.markup).optional(in: xml),
                    checksumAlgorithm: try XML.Member(each: "ChecksumAlgorithm", Amazon.S3.AnnotationEntry.ChecksumAlgorithm.markup).optional(in: xml),
                    replicationStatus: try XML.Member("ReplicationStatus", Amazon.S3.AnnotationEntry.ReplicationStatus.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("AnnotationName", String.markup).write(value.annotationName, into: &xml)
                try XML.Member("LastModified", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.lastModified, into: &xml)
                try XML.Member("ETag", String.markup).write(value.eTag, into: &xml)
                try XML.Member(each: "ChecksumAlgorithm", Amazon.S3.AnnotationEntry.ChecksumAlgorithm.markup).write(value.checksumAlgorithm, into: &xml)
                try XML.Member("Size", Int64.markup).write(value.size, into: &xml)
                try XML.Member("ReplicationStatus", Amazon.S3.AnnotationEntry.ReplicationStatus.markup).write(value.replicationStatus, into: &xml)
            }
        )
    }
}

extension Amazon.S3.AnnotationEntry {
    public enum ChecksumAlgorithm: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case crc32
        case crc32c
        case sha1
        case sha256
        case crc64nvme
        case sha512
        case md5
        case xxhash64
        case xxhash3
        case xxhash128
        case other(String)
    }
}

extension Amazon.S3.AnnotationEntry {
    public enum ReplicationStatus: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case pending
        case failed
        case replica
        case completed
        case other(String)
    }
}
