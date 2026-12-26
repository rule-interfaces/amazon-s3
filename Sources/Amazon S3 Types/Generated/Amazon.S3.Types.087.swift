public import XML

extension Amazon.S3 {
    public struct CreateBucketConfiguration: Hashable, Sendable, XML.Coded {
        public var locationConstraint: Amazon.S3.CreateBucketConfiguration.LocationConstraint?
        public var location: Amazon.S3.LocationInfo?
        public var bucket: Amazon.S3.BucketInfo?
        public var tags: [Amazon.S3.Tag]?

        public init(
            locationConstraint: Amazon.S3.CreateBucketConfiguration.LocationConstraint? = nil,
            location: Amazon.S3.LocationInfo? = nil,
            bucket: Amazon.S3.BucketInfo? = nil,
            tags: [Amazon.S3.Tag]? = nil
        ) {
            self.locationConstraint = locationConstraint
            self.location = location
            self.bucket = bucket
            self.tags = tags
        }
    }
}

extension Amazon.S3.CreateBucketConfiguration.LocationConstraint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "af-south-1": .afSouthminusOne
            case "ap-east-1": .apEastminusOne
            case "ap-east-2": .apEast2
            case "ap-northeast-1": .apNortheastminusOne
            case "ap-northeast-2": .apNortheast2
            case "ap-northeast-3": .apNortheast3
            case "ap-south-1": .apSouthminusOne
            case "ap-south-2": .apSouth2
            case "ap-southeast-1": .apSoutheastminusOne
            case "ap-southeast-2": .apSoutheast2
            case "ap-southeast-3": .apSoutheast3
            case "ap-southeast-4": .apSoutheast4
            case "ap-southeast-5": .apSoutheast5
            case "ap-southeast-6": .apSoutheast6
            case "ap-southeast-7": .apSoutheast7
            case "ca-central-1": .caCentralminusOne
            case "ca-west-1": .caWestminusOne
            case "cn-north-1": .cnNorthminusOne
            case "cn-northwest-1": .cnNorthwestminusOne
            case "EU": .eu
            case "eu-central-1": .euCentralminusOne
            case "eu-central-2": .euCentral2
            case "eu-north-1": .euNorthminusOne
            case "eu-south-1": .euSouthminusOne
            case "eu-south-2": .euSouth2
            case "eu-west-1": .euWestminusOne
            case "eu-west-2": .euWest2
            case "eu-west-3": .euWest3
            case "il-central-1": .ilCentralminusOne
            case "me-central-1": .meCentralminusOne
            case "me-south-1": .meSouthminusOne
            case "mx-central-1": .mxCentralminusOne
            case "sa-east-1": .saEastminusOne
            case "us-east-2": .usEast2
            case "us-gov-east-1": .usGovEastminusOne
            case "us-gov-west-1": .usGovWestminusOne
            case "us-west-1": .usWestminusOne
            case "us-west-2": .usWest2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .afSouthminusOne: "af-south-1"
        case .apEastminusOne: "ap-east-1"
        case .apEast2: "ap-east-2"
        case .apNortheastminusOne: "ap-northeast-1"
        case .apNortheast2: "ap-northeast-2"
        case .apNortheast3: "ap-northeast-3"
        case .apSouthminusOne: "ap-south-1"
        case .apSouth2: "ap-south-2"
        case .apSoutheastminusOne: "ap-southeast-1"
        case .apSoutheast2: "ap-southeast-2"
        case .apSoutheast3: "ap-southeast-3"
        case .apSoutheast4: "ap-southeast-4"
        case .apSoutheast5: "ap-southeast-5"
        case .apSoutheast6: "ap-southeast-6"
        case .apSoutheast7: "ap-southeast-7"
        case .caCentralminusOne: "ca-central-1"
        case .caWestminusOne: "ca-west-1"
        case .cnNorthminusOne: "cn-north-1"
        case .cnNorthwestminusOne: "cn-northwest-1"
        case .eu: "EU"
        case .euCentralminusOne: "eu-central-1"
        case .euCentral2: "eu-central-2"
        case .euNorthminusOne: "eu-north-1"
        case .euSouthminusOne: "eu-south-1"
        case .euSouth2: "eu-south-2"
        case .euWestminusOne: "eu-west-1"
        case .euWest2: "eu-west-2"
        case .euWest3: "eu-west-3"
        case .ilCentralminusOne: "il-central-1"
        case .meCentralminusOne: "me-central-1"
        case .meSouthminusOne: "me-south-1"
        case .mxCentralminusOne: "mx-central-1"
        case .saEastminusOne: "sa-east-1"
        case .usEast2: "us-east-2"
        case .usGovEastminusOne: "us-gov-east-1"
        case .usGovWestminusOne: "us-gov-west-1"
        case .usWestminusOne: "us-west-1"
        case .usWest2: "us-west-2"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.CreateBucketConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    locationConstraint: try XML.Member("LocationConstraint", Amazon.S3.CreateBucketConfiguration.LocationConstraint.markup).optional(in: xml),
                    location: try XML.Member("Location", Amazon.S3.LocationInfo.markup).optional(in: xml),
                    bucket: try XML.Member("Bucket", Amazon.S3.BucketInfo.markup).optional(in: xml),
                    tags: try XML.Member("Tags", XML.Coder.list("Tag", Amazon.S3.Tag.markup)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("LocationConstraint", Amazon.S3.CreateBucketConfiguration.LocationConstraint.markup).write(value.locationConstraint, into: &xml)
                try XML.Member("Location", Amazon.S3.LocationInfo.markup).write(value.location, into: &xml)
                try XML.Member("Bucket", Amazon.S3.BucketInfo.markup).write(value.bucket, into: &xml)
                try XML.Member("Tags", XML.Coder.list("Tag", Amazon.S3.Tag.markup)).write(value.tags, into: &xml)
            }
        )
    }
}

extension Amazon.S3.CreateBucketConfiguration {
    public enum LocationConstraint: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case afSouthminusOne
        case apEastminusOne
        case apEast2
        case apNortheastminusOne
        case apNortheast2
        case apNortheast3
        case apSouthminusOne
        case apSouth2
        case apSoutheastminusOne
        case apSoutheast2
        case apSoutheast3
        case apSoutheast4
        case apSoutheast5
        case apSoutheast6
        case apSoutheast7
        case caCentralminusOne
        case caWestminusOne
        case cnNorthminusOne
        case cnNorthwestminusOne
        case eu
        case euCentralminusOne
        case euCentral2
        case euNorthminusOne
        case euSouthminusOne
        case euSouth2
        case euWestminusOne
        case euWest2
        case euWest3
        case ilCentralminusOne
        case meCentralminusOne
        case meSouthminusOne
        case mxCentralminusOne
        case saEastminusOne
        case usEast2
        case usGovEastminusOne
        case usGovWestminusOne
        case usWestminusOne
        case usWest2
        case other(String)
    }
}
