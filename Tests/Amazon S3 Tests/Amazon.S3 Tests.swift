import Amazon_S3
import Amazon_Signature
import IETF_RFC_1123
import Testing

@Suite struct `Amazon.S3 Tests` {}

extension `Amazon.S3 Tests` {
    static let credential = Amazon.Signature.Credential(id: "AKIAIOSFODNN7EXAMPLE", secret: "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY")
    static let moment = Amazon.Signature.Moment(epoch: .seconds(1_369_353_600))
    static var address: Amazon.S3.Address {
        get throws(IETF.RFC.`1123`.Domain.Error) { Amazon.S3.Address(host: try .init("s3.amazonaws.com")) }
    }

    @Test
    func `a ticket carries a policy for one key and one size, signed as another implementation signs it`() throws {
        let ticket = Amazon.S3.Ticket(
            for: "films/a \"film\", (4-5).mp4",
            size: 150_000_000,
            in: "films",
            of: Amazon.S3.Address(host: try .init("store.example")),
            redirect: "https://example.org/back?a=b&c=",
            expiry: Amazon.Signature.Moment(epoch: .seconds(1_369_353_600 + 1_800)),
            at: Self.moment,
            credential: Self.credential
        )
        #expect(ticket.address == "https://films.store.example/")
        #expect(ticket.fields.map(\.name) == ["key", "success_action_redirect", "x-amz-algorithm", "x-amz-credential", "x-amz-date", "policy", "x-amz-signature"])
        #expect(ticket.fields[3].value == "AKIAIOSFODNN7EXAMPLE/20130524/us-east-1/s3/aws4_request")
        #expect(
            ticket.fields[5].value
                == "eyJleHBpcmF0aW9uIjoiMjAxMy0wNS0yNFQwMDozMDowMFoiLCJjb25kaXRpb25zIjpbeyJidWNrZXQiOiJmaWxtcyJ9LHsia2V5IjoiZmlsbXMvYSBcImZpbG1cIiwgKDQtNSkubXA0In0seyJzdWNjZXNzX2FjdGlvbl9yZWRpcmVjdCI6Imh0dHBzOi8vZXhhbXBsZS5vcmcvYmFjaz9hPWImYz0ifSxbImNvbnRlbnQtbGVuZ3RoLXJhbmdlIiwxNTAwMDAwMDAsMTUwMDAwMDAwXSx7IngtYW16LWFsZ29yaXRobSI6IkFXUzQtSE1BQy1TSEEyNTYifSx7IngtYW16LWNyZWRlbnRpYWwiOiJBS0lBSU9TRk9ETk43RVhBTVBMRS8yMDEzMDUyNC91cy1lYXN0LTEvczMvYXdzNF9yZXF1ZXN0In0seyJ4LWFtei1kYXRlIjoiMjAxMzA1MjRUMDAwMDAwWiJ9XX0="
        )
        #expect(ticket.fields[6].value == "77b60b9ccb70094cbeff97d245dd72e710d349bbeb41724e438c5c5fb210c00e")
    }

    @Test
    func `a link to an object is Amazon's own example, with Amazon's signature`() throws {
        let link = Amazon.S3.Link(to: "test.txt", in: "examplebucket", of: try Self.address, lasting: .seconds(86_400), at: Self.moment, credential: Self.credential)
        #expect(
            link.address
                == "https://examplebucket.s3.amazonaws.com/test.txt?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIAIOSFODNN7EXAMPLE%2F20130524%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20130524T000000Z&X-Amz-Expires=86400&X-Amz-SignedHeaders=host&X-Amz-Signature=aeeed9bbccd4d02ee5c0109b86d86835f995330da4c265957d157751f604d404"
        )
    }

    @Test
    func `a link and a ticket of temporary credentials carry the token, and no description does`() throws {
        let temporary = Amazon.Signature.Credential(id: "key", secret: "secret", token: "to/ken+=")
        let link = Amazon.S3.Link(to: "test.txt", in: "examplebucket", of: try Self.address, lasting: .seconds(60), at: Self.moment, credential: temporary)
        let ticket = Amazon.S3.Ticket(
            for: "a",
            size: 1,
            in: "examplebucket",
            of: try Self.address,
            redirect: "https://example.org",
            expiry: Self.moment,
            at: Self.moment,
            credential: temporary
        )

        #expect(
            link.address.hasPrefix(
                "https://examplebucket.s3.amazonaws.com/test.txt?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=key%2F20130524%2Fus-east-1%2Fs3%2Faws4_request"
                    + "&X-Amz-Date=20130524T000000Z&X-Amz-Expires=60&X-Amz-Security-Token=to%2Fken%2B%3D&X-Amz-SignedHeaders=host&X-Amz-Signature="
            )
        )
        #expect(ticket.fields.last == .init("x-amz-security-token", "to/ken+="))
        #expect(String(describing: link) == "Amazon.S3.Link(https://examplebucket.s3.amazonaws.com/test.txt?<redacted>)")
        var written = String(reflecting: link) + String(reflecting: ticket)
        dump(link, to: &written)
        dump(ticket, to: &written)
        #expect(!written.contains("to/ken+=") && !written.contains("to%2Fken%2B%3D"))
    }

    @Test
    func `a link and a ticket of a bucket in the path hold it there`() throws {
        let address = Amazon.S3.Address(host: try .init("store.example"), style: .path)
        let link = Amazon.S3.Link(to: "a b.txt", in: "films", of: address, lasting: .seconds(60), at: Self.moment, credential: Self.credential)
        let ticket = Amazon.S3.Ticket(
            for: "a",
            size: 1,
            in: "films",
            of: address,
            redirect: "https://example.org",
            expiry: Self.moment,
            at: Self.moment,
            credential: Self.credential
        )

        #expect(link.address.hasPrefix("https://store.example/films/a%20b.txt?X-Amz-Algorithm="))
        #expect(ticket.address == "https://store.example/films")
    }

    @Test(arguments: [("films", true), ("my.films", false), ("Films", false), ("ab", false), ("-films", false), ("films-", false), ("a/b", false)])
    func `only a name that a host can hold stands in it`(bucket: String, isHeld: Bool) throws {
        let address = try Amazon.S3.Address(region: "eu-west-1")

        #expect(address.holds(bucket) == isHeld)
        #expect(address.authority(of: bucket) == (isHeld ? "films.s3.eu-west-1.amazonaws.com" : "s3.eu-west-1.amazonaws.com"))
        #expect(address.path(of: "a", in: bucket) == (isHeld ? "/a" : "/\(bucket)/a"))
    }

    @Test
    func `a range is read from and written as the places of its first and last byte`() {
        #expect(Amazon.S3.Range("bytes=0-9") == Amazon.S3.Range(offset: 0, count: 10))
        #expect(Amazon.S3.Range(offset: 5, count: 10)?.description == "bytes=5-14")
        #expect(Amazon.S3.Range("bytes=9-0") == nil)
        #expect(Amazon.S3.Range("0-9") == nil)
    }

    @Test
    func `a range holds a byte, and its last byte has a place that a number can hold`() {
        let last = Ordinal(UInt.max)
        #expect(Amazon.S3.Range(offset: 0, count: 0) == nil)
        #expect(Amazon.S3.Range(offset: last, count: 1)?.description == "bytes=\(UInt.max)-\(UInt.max)")
        #expect(Amazon.S3.Range(offset: last, count: 2) == nil)
        #expect(Amazon.S3.Range(offset: 0, count: .max)?.description == "bytes=0-\(UInt.max - 1)")
        #expect(Amazon.S3.Range("bytes=1-\(UInt.max)") == Amazon.S3.Range(offset: 1, count: .max))
        #expect(Amazon.S3.Range("bytes=0-\(UInt.max)") == nil)
    }

    @Test
    func `the source of a copy is an address, with its key encoded`() {
        let source = Amazon.S3.Source(bucket: "films", key: "dir/a film, <é>+?.mp4", versionId: "3/L4+k")

        #expect(source.description == "/films/dir/a%20film%2C%20%3C%C3%A9%3E%2B%3F.mp4?versionId=3%2FL4%2Bk")
        #expect(Amazon.S3.Source(source.description) == source)
        #expect(Amazon.S3.Source("films/a") == .init(bucket: "films", key: "a"))
        #expect(Amazon.S3.Source("films") == nil)
        #expect(Amazon.S3.Source("/films/") == nil)
    }
}
