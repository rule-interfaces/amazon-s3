#if HTTPClient
    public import Amazon_S3
    public import Amazon_Signature
    import Amazon_Signature_HTTP_Client
    public import HTTP_Client
    import IETF_RFC_3986

    extension Amazon.S3 {
        public static func client(
            of address: Amazon.S3.Address,
            credential: Amazon.Signature.Credential,
            now: @escaping @Sendable () -> Int,
            over client: HTTP.Client
        ) -> HTTP.Client {
            client
                .signed(by: credential, region: address.region, service: service, now: now)
                .prepared { request throws(HTTP.Client.Error) in try address.placed(request) }
                .origin(IETF.RFC.`3986`.URI(unchecked: address.origin))
                .prepared { request throws(HTTP.Client.Error) in Integrity.added(to: request) }
        }
    }
#endif
