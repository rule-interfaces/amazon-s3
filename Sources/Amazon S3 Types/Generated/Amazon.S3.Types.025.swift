public import XML

extension Amazon.S3 {
    public struct OwnershipControlsRule: Hashable, Sendable, XML.Coded {
        public var objectOwnership: Amazon.S3.OwnershipControlsRule.ObjectOwnership

        public init(objectOwnership: Amazon.S3.OwnershipControlsRule.ObjectOwnership) {
            self.objectOwnership = objectOwnership
        }
    }
}

extension Amazon.S3.OwnershipControlsRule.ObjectOwnership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BucketOwnerPreferred": .bucketOwnerPreferred
            case "ObjectWriter": .objectWriter
            case "BucketOwnerEnforced": .bucketOwnerEnforced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bucketOwnerPreferred: "BucketOwnerPreferred"
        case .objectWriter: "ObjectWriter"
        case .bucketOwnerEnforced: "BucketOwnerEnforced"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.OwnershipControlsRule {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    objectOwnership: try XML.Member("ObjectOwnership", Amazon.S3.OwnershipControlsRule.ObjectOwnership.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ObjectOwnership", Amazon.S3.OwnershipControlsRule.ObjectOwnership.markup).write(value.objectOwnership, into: &xml)
            }
        )
    }
}

extension Amazon.S3.OwnershipControlsRule {
    public enum ObjectOwnership: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case bucketOwnerPreferred
        case objectWriter
        case bucketOwnerEnforced
        case other(String)
    }
}
