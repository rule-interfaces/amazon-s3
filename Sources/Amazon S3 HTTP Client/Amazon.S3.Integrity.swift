#if HTTPClient
    import Amazon_S3
    import Byte
    import HTTP
    import HTTP_Client
    import IETF_RFC_4648
    import IETF_RFC_9110
    import NIST_FIPS_180

    extension Amazon.S3 {
        enum Integrity {}
    }

    extension Amazon.S3.Integrity {
        static let required: Set<String> = [
            "PUT acl", "PUT cors", "PUT default-storage-class", "POST delete", "PUT encryption", "PUT legal-hold",
            "PUT lifecycle", "PUT logging", "PUT metadataAnnotationTable", "POST metadataConfiguration", "PUT metadataInventoryTable",
            "PUT metadataJournalTable", "POST metadataTable", "PUT object-lock", "PUT ownershipControls", "PUT policy",
            "PUT publicAccessBlock", "PUT replication", "PUT requestPayment", "PUT retention", "PUT tagging", "PUT versioning", "PUT website",
        ]

        static func added(to request: HTTP.Router.Request) -> HTTP.Router.Request {
            guard let content = request.content, let word = word(of: request), required.contains("\(request.method) \(word)") else { return request }
            let isSummed = request.headers.contains { field in
                let name = field.name.description.lowercased()
                return name == "content-md5" || name.hasPrefix("x-amz-checksum-")
            }
            guard !isSummed else { return request }
            let digest = IETF.RFC.`4648`.Base64.Encoder()(NIST.FIPS.`180`.SHA256.digest(content).bytes)
            var request = request
            request.headers.append(HTTP.Field(name: .init(unchecked: "x-amz-checksum-sha256"), value: .init(unchecked: digest)))
            return request
        }

        private static func word(of request: HTTP.Router.Request) -> String? {
            guard let query = request.target.reference?.split(separator: "?", maxSplits: 1).dropFirst().first else { return nil }
            return query.split(separator: "&").first?.split(separator: "=").first.map(String.init)
        }
    }
#endif
