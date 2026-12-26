import Amazon_S3

extension Amazon.S3.Holding {
    struct Upload {
        let bucket: String
        let key: String
        var parts: [String: [Byte]] = [:]
    }
}
