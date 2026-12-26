#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_S3
    import Benchmark
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import Testing

    extension Allocations {
        // CEILING: a mirror that reads its children from the value makes the library's three and the list of children;
        // the text of a header that prints as more than fifteen bytes makes one more.
        @Test
        func `Mirrors that hide a value`() {
            Self.record("AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.CompleteMultipartUploadHeaders().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.CompleteMultipartUploadHeaders.Values.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.CompleteMultipartUploadHeaders.Values().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.CopyObjectHeaders.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.CopyObjectHeaders().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.CopyObjectHeaders.Values.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.CopyObjectHeaders.Values().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.CreateMultipartUploadHeaders().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.CreateMultipartUploadHeaders.Values.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.CreateMultipartUploadHeaders.Values().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.CreateSessionHeaders.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.CreateSessionHeaders().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.CreateSessionHeaders.Values.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.CreateSessionHeaders.Values().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.GetObjectHeaders.customMirror", expected: 5) {
                Benchmark.consume(Amazon.S3.API.Reply.GetObjectHeaders().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.GetObjectHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(Amazon.S3.API.Reply.GetObjectHeaders.Values().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.GetPartHeaders.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.GetPartHeaders().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.GetPartHeaders.Values.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.GetPartHeaders.Values().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.HeadObjectHeaders.customMirror", expected: 5) {
                Benchmark.consume(Amazon.S3.API.Reply.HeadObjectHeaders().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.HeadObjectHeaders.Values.customMirror", expected: 5) {
                Benchmark.consume(Amazon.S3.API.Reply.HeadObjectHeaders.Values().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.PutObjectHeaders.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.PutObjectHeaders().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.PutObjectHeaders.Values.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.PutObjectHeaders.Values().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.UploadPartCopyHeaders.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.UploadPartCopyHeaders().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.UploadPartCopyHeaders.Values.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.UploadPartCopyHeaders.Values().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.UploadPartHeaders.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.UploadPartHeaders().customMirror)
            }
            Self.record("AmazonS3Contracts.API.Reply.UploadPartHeaders.Values.customMirror", expected: 4) {
                Benchmark.consume(Amazon.S3.API.Reply.UploadPartHeaders.Values().customMirror)
            }
        }

        // CEILING: a tag's namespace, an end's list and a closure of a coder each stand on the heap.
        @Test
        func `Replies stated as values`() {
            Self.record("AmazonS3Contracts.API.GetBucketLocation.reply", expected: 4) { Benchmark.consume(Amazon.S3.API.GetBucketLocation.reply) }
            Self.record("AmazonS3Contracts.API.SelectObjectContent.stream", expected: 1) { Benchmark.consume(Amazon.S3.API.SelectObjectContent.stream) }
        }

        // CEILING: a host is a text that is checked label by label, and a source is split and decoded part by part.
        @Test
        func `Addresses read from a text`() {
            Self.record("Amazon.S3.Address.init(region:style:)", expected: 3) {
                do { Benchmark.consume(try Amazon.S3.Address(region: "a", style: .bucket)) } catch {}
            }
            Self.record("Amazon.S3.Source.init(_:)", expected: 16) { Benchmark.consume(Amazon.S3.Source("/a/b?versionId=c")) }
        }
    }
#endif
