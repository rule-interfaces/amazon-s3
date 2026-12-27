extension Amazon.S3.Address {
    @frozen public enum Style: Hashable {
        case bucket
        case path
    }
}
