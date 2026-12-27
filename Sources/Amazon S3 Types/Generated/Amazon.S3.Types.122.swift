public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Amazon.S3 {
    public struct ObjectVersion: Hashable, Sendable, XML.Coded {
        public var eTag: String?
        public var checksumAlgorithm: [Amazon.S3.ObjectVersion.ChecksumAlgorithm]?
        public var checksumType: Amazon.S3.ObjectVersion.ChecksumType?
        public var size: Int64?
        public var storageClass: String?
        public var key: String?
        public var versionId: String?
        public var isLatest: Bool?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var owner: Amazon.S3.Owner?
        public var restoreStatus: Amazon.S3.RestoreStatus?

        public init(
            eTag: String? = nil,
            checksumAlgorithm: [Amazon.S3.ObjectVersion.ChecksumAlgorithm]? = nil,
            checksumType: Amazon.S3.ObjectVersion.ChecksumType? = nil,
            size: Int64? = nil,
            storageClass: String? = nil,
            key: String? = nil,
            versionId: String? = nil,
            isLatest: Bool? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            owner: Amazon.S3.Owner? = nil,
            restoreStatus: Amazon.S3.RestoreStatus? = nil
        ) {
            self.eTag = eTag
            self.checksumAlgorithm = checksumAlgorithm
            self.checksumType = checksumType
            self.size = size
            self.storageClass = storageClass
            self.key = key
            self.versionId = versionId
            self.isLatest = isLatest
            self.lastModified = lastModified
            self.owner = owner
            self.restoreStatus = restoreStatus
        }
    }
}

extension Amazon.S3.ObjectVersion.ChecksumAlgorithm {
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

extension Amazon.S3.ObjectVersion.ChecksumType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPOSITE": .composite
            case "FULL_OBJECT": .fullObject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .composite: "COMPOSITE"
        case .fullObject: "FULL_OBJECT"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.ObjectVersion {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    eTag: try XML.Member("ETag", String.markup).optional(in: xml),
                    checksumAlgorithm: try XML.Member(each: "ChecksumAlgorithm", Amazon.S3.ObjectVersion.ChecksumAlgorithm.markup).optional(in: xml),
                    checksumType: try XML.Member("ChecksumType", Amazon.S3.ObjectVersion.ChecksumType.markup).optional(in: xml),
                    size: try XML.Member("Size", Int64.markup).optional(in: xml),
                    storageClass: try XML.Member("StorageClass", String.markup).optional(in: xml),
                    key: try XML.Member("Key", String.markup).optional(in: xml),
                    versionId: try XML.Member("VersionId", String.markup).optional(in: xml),
                    isLatest: try XML.Member("IsLatest", Bool.markup).optional(in: xml),
                    lastModified: try XML.Member("LastModified", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml),
                    owner: try XML.Member("Owner", Amazon.S3.Owner.markup).optional(in: xml),
                    restoreStatus: try XML.Member("RestoreStatus", Amazon.S3.RestoreStatus.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ETag", String.markup).write(value.eTag, into: &xml)
                try XML.Member(each: "ChecksumAlgorithm", Amazon.S3.ObjectVersion.ChecksumAlgorithm.markup).write(value.checksumAlgorithm, into: &xml)
                try XML.Member("ChecksumType", Amazon.S3.ObjectVersion.ChecksumType.markup).write(value.checksumType, into: &xml)
                try XML.Member("Size", Int64.markup).write(value.size, into: &xml)
                try XML.Member("StorageClass", String.markup).write(value.storageClass, into: &xml)
                try XML.Member("Key", String.markup).write(value.key, into: &xml)
                try XML.Member("VersionId", String.markup).write(value.versionId, into: &xml)
                try XML.Member("IsLatest", Bool.markup).write(value.isLatest, into: &xml)
                try XML.Member("LastModified", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.lastModified, into: &xml)
                try XML.Member("Owner", Amazon.S3.Owner.markup).write(value.owner, into: &xml)
                try XML.Member("RestoreStatus", Amazon.S3.RestoreStatus.markup).write(value.restoreStatus, into: &xml)
            }
        )
    }
}

extension Amazon.S3.ObjectVersion {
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

extension Amazon.S3.ObjectVersion {
    public enum ChecksumType: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case composite
        case fullObject
        case other(String)
    }
}
