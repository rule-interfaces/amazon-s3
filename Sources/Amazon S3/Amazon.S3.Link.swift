public import Amazon_Signature

extension Amazon.S3 {
    @frozen
    public struct Link: Equatable {
        public let address: String

        public init(
            to key: String,
            in bucket: Bucket,
            lasting duration: Duration,
            at moment: Amazon.Signature.Moment,
            credential: Amazon.Signature.Credential
        ) {
            let scope = Amazon.Signature.Scope(moment: moment, region: bucket.region, service: Amazon.S3.service)
            let path = Amazon.Signature.Path("/" + key)
            let query = Amazon.Signature.query(lasting: duration, in: scope, credential: credential)
            let request = Amazon.Signature.Request(
                method: "GET",
                path: path,
                query: query,
                headers: [.init("Host", bucket.authority)],
                payload: Self.unsigned
            )
            let signature = Amazon.Signature.code(of: request, at: moment, region: bucket.region, service: Amazon.S3.service, credential: credential)
            let parameters: [String] = (query + [.init("X-Amz-Signature", signature)]).map {
                Amazon.Signature.escaped($0.name, slash: .escaped) + "=" + Amazon.Signature.escaped($0.value, slash: .escaped)
            }
            address = bucket.address + Amazon.Signature.escaped(path.text, slash: .kept) + "?" + parameters.joined(separator: "&")
        }
    }
}

extension Amazon.S3.Link {
    static let unsigned = "UNSIGNED-PAYLOAD"
}

extension Amazon.S3.Link: Swift.Hashable {}

extension Amazon.S3.Link: Swift.CustomStringConvertible, Swift.CustomDebugStringConvertible {
    public var description: String {
        "Amazon.S3.Link(" + address.prefix(while: { $0 != "?" }) + "?<redacted>)"
    }

    public var debugDescription: String { description }
}

#if !hasFeature(Embedded)
    extension Amazon.S3.Link: Swift.CustomReflectable {
        public var customMirror: Mirror { Mirror(self, children: ["address": description]) }
    }
#endif
