extension Amazon.S3.Listing {
    @frozen public struct Page: Hashable {
        public let entries: [Entry]
        public let prefixes: [String]
        public let next: String?

        public init(entries: [Entry], prefixes: [String] = [], next: String? = nil) {
            self.entries = entries
            self.prefixes = prefixes
            self.next = next
        }
    }
}
