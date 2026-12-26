#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_S3_Contracts_1
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonS3Contracts1.ObjectLambda.WriteGetObjectResponse.route", expected: 2) { Benchmark.consume(AmazonS3Contracts1.ObjectLambda.WriteGetObjectResponse.route) }
        }
    }
#endif
