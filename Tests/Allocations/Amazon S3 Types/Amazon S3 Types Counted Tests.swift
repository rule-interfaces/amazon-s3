#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_S3_Types
    import Benchmark
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Failure of a call`() {
            Self.record("Amazon.S3.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Amazon.S3.Failure.unreachable(HTTP.Router.Error.mismatch))
            }
            Self.record("Amazon.S3.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Amazon.S3.Failure.unreadable(.mismatch))
            }
        }

        @Test
        func `Refusal without a document`() {
            let refusal = Amazon.S3.Failure.refusal
            let refused = Amazon.S3.Failure.refused(.badRequest, reason: nil)
            Self.record("Amazon.S3.Failure.Refusal.parse(_:)", expected: 0) {
                var response = HTTP.Router.Response(status: .badRequest)
                do throws(HTTP.Router.Error) { Benchmark.consume(try refusal.parse(&response)) } catch {}
            }
            Self.record("Amazon.S3.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) { try refusal.serialize(refused, into: &response) } catch {}
                Benchmark.consume(response)
            }
        }
    }
#endif
