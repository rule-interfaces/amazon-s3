#if HTTPClient
    import Amazon_S3
    import Byte
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110

    extension Amazon.S3.Address {
        func placed(_ request: HTTP.Router.Request) throws(HTTP.Client.Error) -> HTTP.Router.Request {
            guard case .resource(let uri) = request.target else { throw .malformed }
            guard uri.base?.value == origin, let first = uri.path.segments.first, !first.isEmpty else { return request }
            let bucket = String(decoding: IETF.RFC.`3986`.percentDecode(first.utf8), as: UTF8.self)
            guard !bucket.contains("/") else { throw .malformed }
            guard holds(bucket) else { return request }
            var request = request
            let path = uri.path.segments.dropFirst().joined(separator: "/")
            let query = uri.query.map { "?\($0)" } ?? ""
            request.target = .resource(IETF.RFC.`3986`.URI(unchecked: "https://\(authority(of: bucket))/\(path)\(query)"))
            return request
        }
    }
#endif
