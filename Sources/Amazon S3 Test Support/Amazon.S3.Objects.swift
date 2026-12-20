public import Amazon_S3

extension Amazon.S3.Objects {
    public static func holding(_ held: Amazon.S3.Holding) -> Self {
        Self(
            write: { input throws(Amazon.S3.Failure) in await held.write(input.bytes, to: input.key) },
            slice: { input throws(Amazon.S3.Failure) in try await held.slice(input.key, range: input.range) },
            size: { input throws(Amazon.S3.Failure) in try await held.size(of: input.key) },
            read: { input throws(Amazon.S3.Failure) in try await held.read(input.key) },
            remove: { input throws(Amazon.S3.Failure) in await held.remove(input.key) }
        )
    }
}
