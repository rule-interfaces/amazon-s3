import IETF_RFC_3986

extension Amazon.S3 {
    @frozen public struct Source: Hashable, Sendable {
        public let bucket: String
        public let key: String
        public let versionId: String?

        public init(bucket: String, key: String, versionId: String? = nil) {
            self.bucket = bucket
            self.key = key
            self.versionId = versionId
        }
    }
}

extension Amazon.S3.Source: LosslessStringConvertible {
    public init?(_ description: String) {
        let parts = description.split(separator: "?versionId=", maxSplits: 1, omittingEmptySubsequences: false)
        let names = parts[0].drop { $0 == "/" }.split(separator: "/", maxSplits: 1, omittingEmptySubsequences: false)
        guard names.count == 2, !names[0].isEmpty, !names[1].isEmpty else { return nil }
        self.init(
            bucket: Self.decoded(names[0]),
            key: Self.decoded(names[1]),
            versionId: parts.count > 1 ? Self.decoded(parts[1]) : nil
        )
    }

    public var description: String {
        "/" + Amazon.Signature.escaped(bucket, slash: .escaped) + "/" + Amazon.Signature.escaped(key, slash: .kept)
            + (versionId.map { "?versionId=" + Amazon.Signature.escaped($0, slash: .escaped) } ?? "")
    }

    private static func decoded(_ text: Substring) -> String {
        String(decoding: IETF.RFC.`3986`.percentDecode(text.utf8), as: UTF8.self)
    }
}
