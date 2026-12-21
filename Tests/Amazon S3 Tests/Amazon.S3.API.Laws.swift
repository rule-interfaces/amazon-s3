import Amazon_S3
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Interface

extension Amazon.S3.API {
    enum Laws {}
}

extension Amazon.S3.API.Laws {
    static func reads(_ call: Amazon.S3.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.S3.API.router)
    }

    static func answers<Head: HTTP.Answered>(
        _ operation: Head.Type,
        _ input: Head.Input,
        at path: Interface.Path<Amazon.S3.API, Head.Owner>,
        as implementation: Amazon.S3.API
    ) async -> Bool
    where Head.Input: Copyable, Head.Output: Equatable & Copyable, Head.Failure: Equatable {
        await HTTP.Law.answers(operation, input, at: path, as: implementation)
    }
}
