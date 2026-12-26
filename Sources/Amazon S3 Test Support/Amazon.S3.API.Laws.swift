public import Amazon_S3

extension Amazon.S3.API {
    public enum Laws {}
}

extension Amazon.S3.API.Laws {
    public static func reads(_ call: Amazon.S3.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.S3.API.router)
    }
}
