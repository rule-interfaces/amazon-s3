extension Amazon.S3 {
    @frozen public struct Source: Hashable {
        public let bucket: String
        public let key: Amazon.S3.Key

        public init(bucket: String, key: Amazon.S3.Key) {
            self.bucket = bucket
            self.key = key
        }
    }
}
