public import Form
public import XML

extension Amazon.S3 {
    public static func origin(region: String = "us-east-1") -> String {
        "https://s3.\(region).amazonaws.com"
    }

    public static func dualStackOrigin(region: String = "us-east-1") -> String {
        "https://s3.dualstack.\(region).amazonaws.com"
    }

    public static func fipsOrigin(region: String = "us-east-1") -> String {
        "https://s3-fips.\(region).amazonaws.com"
    }

    public static func fipsDualStackOrigin(region: String = "us-east-1") -> String {
        "https://s3-fips.dualstack.\(region).amazonaws.com"
    }

    public static func bucketOrigin(bucket: String, region: String = "us-east-1") -> String {
        "https://\(bucket).s3.\(region).amazonaws.com"
    }

    public static func bucketDualStackOrigin(bucket: String, region: String = "us-east-1") -> String {
        "https://\(bucket).s3.dualstack.\(region).amazonaws.com"
    }

    public static func bucketFipsOrigin(bucket: String, region: String = "us-east-1") -> String {
        "https://\(bucket).s3-fips.\(region).amazonaws.com"
    }

    public static func bucketFipsDualStackOrigin(bucket: String, region: String = "us-east-1") -> String {
        "https://\(bucket).s3-fips.dualstack.\(region).amazonaws.com"
    }
}

extension Amazon.S3 {
    public static func markup<Value: Form.Coded & Sendable>(of _: Value.Type) -> XML.Coder<Value> {
        .init(
            text: { (text: String) throws(XML.Error) in
                var node = Form.Node.value(text)
                do throws(Form.Error) {
                    return try Value.fields.parse(&node)
                } catch {
                    throw .typeMismatch(expected: "\(Value.self)", got: text)
                }
            },
            write: { (value: Value) throws(XML.Error) in
                var node = Form.Node.empty
                do throws(Form.Error) {
                    try Value.fields.serialize(value, into: &node)
                } catch {
                    throw .typeMismatch(expected: "\(Value.self)", got: "a value that has no text")
                }
                guard case .value(let text) = node else { return "" }
                return text
            }
        )
    }
}
