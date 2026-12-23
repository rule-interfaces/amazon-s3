public import Cardinal

extension Amazon.S3 {
    @frozen public struct Listing: Hashable {
        public let prefix: String?
        public let delimiter: String?
        public let limit: Cardinal?
        public let continuation: String?

        public init(prefix: String? = nil, delimiter: String? = nil, limit: Cardinal? = nil, continuation: String? = nil) {
            self.prefix = prefix
            self.delimiter = delimiter
            self.limit = limit
            self.continuation = continuation
        }
    }
}
