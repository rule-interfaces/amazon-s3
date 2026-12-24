import Byte

extension Amazon.S3 {
    struct Document {
        var bytes: [Byte] = []

        init(capacity: Int) {
            bytes.reserveCapacity(capacity)
        }
    }
}

extension Amazon.S3.Document: TextOutputStream {
    mutating func write(_ string: String) {
        for byte in string.utf8 { bytes.append(Byte(bitPattern: byte)) }
    }
}
