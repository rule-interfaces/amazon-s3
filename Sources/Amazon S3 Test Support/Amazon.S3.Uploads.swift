public import Amazon_S3

extension Amazon.S3.Uploads {
    public static func holding(_ held: Amazon.S3.Holding) -> Self {
        Self(
            start: { input throws(Amazon.S3.Failure) in await held.start(input.key) },
            send: { input throws(Amazon.S3.Failure) in try await held.send(input.bytes, to: input.upload, part: input.number) },
            finish: { input throws(Amazon.S3.Failure) in try await held.finish(input.upload, tags: input.tags) },
            abandon: { input throws(Amazon.S3.Failure) in try await held.abandon(input.upload) }
        )
    }
}
