import Cardinal
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension Amazon.S3.Listing {
    @frozen public struct Query: Hashable {
        public init() {}
    }
}

extension Amazon.S3.Listing.Query: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = Amazon.S3.Listing

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Request) throws(HTTP.Router.Error) -> Amazon.S3.Listing {
        try HTTP.Query.Pair("list-type", "2").parse(&input)
        return Amazon.S3.Listing(
            prefix: try HTTP.Query.Field<String>.Optional("prefix").parse(&input),
            delimiter: try HTTP.Query.Field<String>.Optional("delimiter").parse(&input),
            limit: try HTTP.Query.Field<UInt>.Optional("max-keys").parse(&input).map { Cardinal($0) },
            continuation: try HTTP.Query.Field<String>.Optional("continuation-token").parse(&input)
        )
    }

    public func serialize(_ output: Amazon.S3.Listing, into buffer: inout HTTP.Router.Request) throws(HTTP.Router.Error) {
        try HTTP.Query.Pair("list-type", "2").serialize((), into: &buffer)
        try HTTP.Query.Field<String>.Optional("prefix").serialize(output.prefix, into: &buffer)
        try HTTP.Query.Field<String>.Optional("delimiter").serialize(output.delimiter, into: &buffer)
        try HTTP.Query.Field<UInt>.Optional("max-keys").serialize(output.limit.map { UInt($0) }, into: &buffer)
        try HTTP.Query.Field<String>.Optional("continuation-token").serialize(output.continuation, into: &buffer)
    }
}
