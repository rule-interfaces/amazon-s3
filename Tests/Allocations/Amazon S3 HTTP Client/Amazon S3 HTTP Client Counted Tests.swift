#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_S3
    import Amazon_S3_HTTP_Client
    import Amazon_Signature
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_1123
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        // CEILING: a client is closures over the client it goes through, and this one has four steps.
        @Test
        func `Client that signs`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let credential = Amazon.Signature.Credential(id: "id", secret: "secret")
            let address = try Amazon.S3.Address(region: "eu-west-1")
            Self.record("Amazon.S3.client(of:credential:now:over:)", expected: 28) {
                Benchmark.consume(Amazon.S3.client(of: address, credential: credential, now: { 0 }, over: network))
            }
        }
    }
#endif
