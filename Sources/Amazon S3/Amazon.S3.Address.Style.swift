extension Amazon.S3.Address {
    @frozen public enum Style: Hashable, Sendable {
        case bucket
        case path
    }
}
