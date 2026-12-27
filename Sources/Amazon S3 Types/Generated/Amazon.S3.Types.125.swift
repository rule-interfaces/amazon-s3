public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Amazon.S3 {
    public struct Part: Hashable, Sendable, XML.Coded {
        public var partNumber: Int32?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var eTag: String?
        public var size: Int64?
        public var checksumCrc32: String?
        public var checksumCrc32c: String?
        public var checksumCrc64nvme: String?
        public var checksumSha1: String?
        public var checksumSha256: String?
        public var checksumSha512: String?
        public var checksumMd5: String?
        public var checksumXxhash64: String?
        public var checksumXxhash3: String?
        public var checksumXxhash128: String?

        public init(
            partNumber: Int32? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eTag: String? = nil,
            size: Int64? = nil,
            checksumCrc32: String? = nil,
            checksumCrc32c: String? = nil,
            checksumCrc64nvme: String? = nil,
            checksumSha1: String? = nil,
            checksumSha256: String? = nil,
            checksumSha512: String? = nil,
            checksumMd5: String? = nil,
            checksumXxhash64: String? = nil,
            checksumXxhash3: String? = nil,
            checksumXxhash128: String? = nil
        ) {
            self.partNumber = partNumber
            self.lastModified = lastModified
            self.eTag = eTag
            self.size = size
            self.checksumCrc32 = checksumCrc32
            self.checksumCrc32c = checksumCrc32c
            self.checksumCrc64nvme = checksumCrc64nvme
            self.checksumSha1 = checksumSha1
            self.checksumSha256 = checksumSha256
            self.checksumSha512 = checksumSha512
            self.checksumMd5 = checksumMd5
            self.checksumXxhash64 = checksumXxhash64
            self.checksumXxhash3 = checksumXxhash3
            self.checksumXxhash128 = checksumXxhash128
        }
    }
}

extension Amazon.S3.Part {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    partNumber: try XML.Member("PartNumber", Int32.markup).optional(in: xml),
                    lastModified: try XML.Member("LastModified", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml),
                    eTag: try XML.Member("ETag", String.markup).optional(in: xml),
                    size: try XML.Member("Size", Int64.markup).optional(in: xml),
                    checksumCrc32: try XML.Member("ChecksumCRC32", String.markup).optional(in: xml),
                    checksumCrc32c: try XML.Member("ChecksumCRC32C", String.markup).optional(in: xml),
                    checksumCrc64nvme: try XML.Member("ChecksumCRC64NVME", String.markup).optional(in: xml),
                    checksumSha1: try XML.Member("ChecksumSHA1", String.markup).optional(in: xml),
                    checksumSha256: try XML.Member("ChecksumSHA256", String.markup).optional(in: xml),
                    checksumSha512: try XML.Member("ChecksumSHA512", String.markup).optional(in: xml),
                    checksumMd5: try XML.Member("ChecksumMD5", String.markup).optional(in: xml),
                    checksumXxhash64: try XML.Member("ChecksumXXHASH64", String.markup).optional(in: xml),
                    checksumXxhash3: try XML.Member("ChecksumXXHASH3", String.markup).optional(in: xml),
                    checksumXxhash128: try XML.Member("ChecksumXXHASH128", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("PartNumber", Int32.markup).write(value.partNumber, into: &xml)
                try XML.Member("LastModified", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.lastModified, into: &xml)
                try XML.Member("ETag", String.markup).write(value.eTag, into: &xml)
                try XML.Member("Size", Int64.markup).write(value.size, into: &xml)
                try XML.Member("ChecksumCRC32", String.markup).write(value.checksumCrc32, into: &xml)
                try XML.Member("ChecksumCRC32C", String.markup).write(value.checksumCrc32c, into: &xml)
                try XML.Member("ChecksumCRC64NVME", String.markup).write(value.checksumCrc64nvme, into: &xml)
                try XML.Member("ChecksumSHA1", String.markup).write(value.checksumSha1, into: &xml)
                try XML.Member("ChecksumSHA256", String.markup).write(value.checksumSha256, into: &xml)
                try XML.Member("ChecksumSHA512", String.markup).write(value.checksumSha512, into: &xml)
                try XML.Member("ChecksumMD5", String.markup).write(value.checksumMd5, into: &xml)
                try XML.Member("ChecksumXXHASH64", String.markup).write(value.checksumXxhash64, into: &xml)
                try XML.Member("ChecksumXXHASH3", String.markup).write(value.checksumXxhash3, into: &xml)
                try XML.Member("ChecksumXXHASH128", String.markup).write(value.checksumXxhash128, into: &xml)
            }
        )
    }
}
