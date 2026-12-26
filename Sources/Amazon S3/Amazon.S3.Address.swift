public import IETF_RFC_1123

extension Amazon.S3 {
    @frozen public struct Address: Hashable, Sendable {
        public let host: IETF.RFC.`1123`.Domain
        public let region: String
        public let style: Style

        public init(host: IETF.RFC.`1123`.Domain, region: String = "us-east-1", style: Style = .bucket) {
            self.host = host
            self.region = region
            self.style = style
        }

        public init(region: String, style: Style = .bucket) throws(IETF.RFC.`1123`.Domain.Error) {
            self.init(host: try .init("s3.\(region).amazonaws.com"), region: region, style: style)
        }
    }
}

extension Amazon.S3.Address {
    public var origin: String { "https://\(host)" }

    public func holds(_ bucket: String) -> Bool {
        guard style == .bucket, (3...63).contains(bucket.utf8.count) else { return false }
        let isAllowed = bucket.utf8.allSatisfy { (0x61...0x7A).contains($0) || (0x30...0x39).contains($0) || $0 == 0x2D }
        return isAllowed && bucket.utf8.first != 0x2D && bucket.utf8.last != 0x2D
    }

    public func authority(of bucket: String) -> String {
        holds(bucket) ? "\(bucket).\(host)" : host.description
    }

    public func path(of key: String, in bucket: String) -> String {
        holds(bucket) ? "/\(key)" : "/\(bucket)/\(key)"
    }
}
