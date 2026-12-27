extension Amazon.S3 {
    public static func origin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(25 + region.utf8.count)
        address += "https://s3."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func dualStackOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(35 + region.utf8.count)
        address += "https://s3.dualstack."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func fipsOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(30 + region.utf8.count)
        address += "https://s3-fips."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func fipsDualStackOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(40 + region.utf8.count)
        address += "https://s3-fips.dualstack."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func bucketOrigin(bucket: String, region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(26 + bucket.utf8.count + region.utf8.count)
        address += "https://"
        address += bucket
        address += ".s3."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func bucketDualStackOrigin(bucket: String, region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(36 + bucket.utf8.count + region.utf8.count)
        address += "https://"
        address += bucket
        address += ".s3.dualstack."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func bucketFipsOrigin(bucket: String, region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(31 + bucket.utf8.count + region.utf8.count)
        address += "https://"
        address += bucket
        address += ".s3-fips."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func bucketFipsDualStackOrigin(bucket: String, region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(41 + bucket.utf8.count + region.utf8.count)
        address += "https://"
        address += bucket
        address += ".s3-fips.dualstack."
        address += region
        address += ".amazonaws.com"
        return address
    }
}
