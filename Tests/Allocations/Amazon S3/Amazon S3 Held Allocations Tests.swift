#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_S3
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Router
    import IETF_RFC_9110
    import Testing
    import Time

    extension Allocations {
        static var request: HTTP.Router.Request { IETF.RFC.`9110`.Message.Request<[Byte]>.blank }

        static var response: HTTP.Router.Response { IETF.RFC.`9110`.Message.Response<[Byte]>.blank }

        static let modified = Time.Instant(secondsSinceUnixEpoch: 946_684_800)

        // CEILING: The request holds the pairs of its query, and the router encodes each name and value.
        @Test
        func `Amazon.S3.Listing.Query by hand`() {
            var request = Self.request
            let listing = Amazon.S3.Listing()
            Self.record("Amazon.S3.Listing.Query.serialize(_:into:)", expected: 9) {
                Benchmark.consume(try? Amazon.S3.Listing.Query().serialize(listing, into: &request))
            }
        }

        // CEILING: An answer holds its body and headers, a list also the text of each entry's date, and the
        // XML reader allocates before it refuses an empty body.
        @Test
        func `Amazon.S3 answers by hand`() {
            var response = Self.response
            Self.record("Amazon.S3.Listing.Results.parse(_:)", expected: 1) {
                Benchmark.consume(try? Amazon.S3.Listing.Results().parse(&response))
            }
            let page = Amazon.S3.Listing.Page(entries: [.init(key: "a", size: 1, tag: "a", modified: Self.modified)])
            Self.record("Amazon.S3.Listing.Results.serialize(_:into:)", expected: 3) {
                Benchmark.consume(try? Amazon.S3.Listing.Results().serialize(page, into: &response))
            }
            let metadata = Amazon.S3.Metadata(size: 1, type: "a", tag: "a", modified: Self.modified)
            Self.record("Amazon.S3.Metadata.Headers.serialize(_:into:)", expected: 1) {
                Benchmark.consume(try? Amazon.S3.Metadata.Headers().serialize(metadata, into: &response))
            }
            Self.record("Amazon.S3.Source.Copied.serialize(_:into:)", expected: 1) {
                Benchmark.consume(try? Amazon.S3.Source.Copied().serialize((), into: &response))
            }
            Self.record("Amazon.S3.Upload.Completed.serialize(_:into:)", expected: 1) {
                Benchmark.consume(try? Amazon.S3.Upload.Completed().serialize((), into: &response))
            }
            let upload = Amazon.S3.Upload(key: "a", id: "a")
            Self.record("Amazon.S3.Upload.Initiation.serialize(_:into:)", expected: 1) {
                Benchmark.consume(try? Amazon.S3.Upload.Initiation().serialize(upload, into: &response))
            }
        }

        // CEILING: A request holds its body and its headers, and the signature's escaping makes its own text.
        @Test
        func `Amazon.S3 requests by hand`() {
            var request = Self.request
            let source = Amazon.S3.Source(bucket: "a", key: "a")
            Self.record("Amazon.S3.Source.Header.serialize(_:into:)", expected: 2) {
                Benchmark.consume(try? Amazon.S3.Source.Header().serialize(source, into: &request))
            }
            let tags = ["a", "b"]
            Self.record("Amazon.S3.Upload.Completion.serialize(_:into:)", expected: 1) {
                Benchmark.consume(try? Amazon.S3.Upload.Completion().serialize(tags, into: &request))
            }
        }

        // CEILING: A coder holds the closures it composes.
        @Test
        func `Amazon.S3.Upload.Address by hand`() {
            Self.record("Amazon.S3.Upload.Address.body", expected: 2) { Benchmark.consume(Amazon.S3.Upload.Address().body) }
        }
    }
#endif
