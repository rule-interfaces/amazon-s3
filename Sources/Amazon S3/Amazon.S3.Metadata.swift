public import Cardinal
public import Time

extension Amazon.S3 {
    @frozen public struct Metadata: Hashable {
        public let size: Cardinal
        public let type: String?
        public let tag: String
        public let modified: Time.Instant
        public let user: [String: String]

        public init(size: Cardinal, type: String?, tag: String, modified: Time.Instant, user: [String: String] = [:]) {
            self.size = size
            self.type = type
            self.tag = tag
            self.modified = modified
            self.user = user
        }
    }
}
