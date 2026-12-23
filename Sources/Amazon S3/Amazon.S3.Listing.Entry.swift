public import Cardinal
public import Time

extension Amazon.S3.Listing {
    @frozen public struct Entry: Hashable {
        public let key: Amazon.S3.Key
        public let size: Cardinal
        public let tag: String
        public let modified: Time.Instant

        public init(key: Amazon.S3.Key, size: Cardinal, tag: String, modified: Time.Instant) {
            self.key = key
            self.size = size
            self.tag = tag
            self.modified = modified
        }
    }
}
