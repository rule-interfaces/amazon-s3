public import Amazon_S3

extension Amazon.S3.Buckets {
    public static func holding(_ held: Amazon.S3.Holding) -> Self {
        Self(create: { _ throws(Amazon.S3.Failure) in await held.create() })
    }
}
