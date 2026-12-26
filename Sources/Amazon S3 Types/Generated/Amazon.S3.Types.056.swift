public import XML

extension Amazon.S3 {
    public struct GetBucketRequestPaymentOutput: Hashable, Sendable, XML.Coded {
        public var payer: Amazon.S3.GetBucketRequestPaymentOutput.Payer?

        public init(payer: Amazon.S3.GetBucketRequestPaymentOutput.Payer? = nil) {
            self.payer = payer
        }
    }
}

extension Amazon.S3.GetBucketRequestPaymentOutput.Payer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Requester": .requester
            case "BucketOwner": .bucketOwner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requester: "Requester"
        case .bucketOwner: "BucketOwner"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.GetBucketRequestPaymentOutput {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    payer: try XML.Member("Payer", Amazon.S3.GetBucketRequestPaymentOutput.Payer.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Payer", Amazon.S3.GetBucketRequestPaymentOutput.Payer.markup).write(value.payer, into: &xml)
            }
        )
    }
}

extension Amazon.S3.GetBucketRequestPaymentOutput {
    public enum Payer: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case requester
        case bucketOwner
        case other(String)
    }
}
