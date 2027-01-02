public import Amazon_Signature
import Byte
public import Cardinal
import IETF_RFC_4648

extension Amazon.S3 {
    public struct Ticket: Hashable, Sendable {
        public let address: String
        public let fields: [Amazon.Signature.Pair]

        public init(
            for key: String,
            size: Cardinal,
            in bucket: String,
            of address: Address,
            redirect: String,
            expiry: Amazon.Signature.Moment,
            at moment: Amazon.Signature.Moment,
            credential: Amazon.Signature.Credential
        ) {
            let scope = Amazon.Signature.Scope(moment: moment, region: address.region, service: Amazon.S3.service)
            let holder = credential.id + "/" + scope.description
            let quoted = Self.quoted
            var conditions: [String] = [
                "{\"bucket\":" + quoted(bucket) + "}",
                "{\"key\":" + quoted(key) + "}",
                "{\"success_action_redirect\":" + quoted(redirect) + "}",
                "[\"content-length-range\",\(size),\(size)]",
                "{\"x-amz-algorithm\":" + quoted(Amazon.Signature.algorithm) + "}",
                "{\"x-amz-credential\":" + quoted(holder) + "}",
                "{\"x-amz-date\":" + quoted(moment.stamp) + "}",
            ]
            if let token = credential.token { conditions.append("{\"x-amz-security-token\":" + quoted(token) + "}") }
            let text = "{\"expiration\":" + quoted(expiry.extended) + ",\"conditions\":[" + conditions.joined(separator: ",") + "]}"
            let policy = IETF.RFC.`4648`.Base64.Encoder()([Byte](bitPatterns: text.utf8))
            self.address = "https://" + address.authority(of: bucket) + (address.holds(bucket) ? "/" : "/" + Amazon.Signature.escaped(bucket, slash: .escaped))
            var fields: [Amazon.Signature.Pair] = [
                .init("key", key),
                .init("success_action_redirect", redirect),
                .init("x-amz-algorithm", Amazon.Signature.algorithm),
                .init("x-amz-credential", holder),
                .init("x-amz-date", moment.stamp),
                .init("policy", policy),
                .init("x-amz-signature", Amazon.Signature.code(of: policy, key: Amazon.Signature.key(of: credential, for: scope))),
            ]
            if let token = credential.token { fields.append(.init("x-amz-security-token", token)) }
            self.fields = fields
        }
    }
}

extension Amazon.S3.Ticket {
    static func quoted(_ text: String) -> String {
        var result = "\""
        for scalar in text.unicodeScalars {
            switch scalar {
            case "\"": result += "\\\""

            case "\\": result += "\\\\"

            case _ where scalar.value < 0x20:
                let digits = String(scalar.value, radix: 16)
                result += "\\u" + String(repeating: "0", count: 4 - digits.count) + digits

            default: result.unicodeScalars.append(scalar)
            }
        }
        return result + "\""
    }
}
