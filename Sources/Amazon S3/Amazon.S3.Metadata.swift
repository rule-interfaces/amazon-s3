public import Cardinal
internal import Product_Macro
public import Time

extension Amazon.S3 {
    @Memberwise
    @frozen public struct Metadata: Hashable {
        public let size: Cardinal
        public let type: String?
        public let tag: String
        public let modified: Time.Instant
        @Default([:]) public let user: [String: String]
    }
}
