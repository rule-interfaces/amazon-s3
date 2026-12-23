public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110

extension Amazon.S3.Objects.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        Amazon.S3.Bucket.Root()
        Amazon.S3.Listing.Query()
    }

    public static var reply: HTTP.Reply.Answer<Amazon.S3.Listing.Results, Amazon.S3.Failure.Refusal> {
        .init(Amazon.S3.Listing.Results(), or: Amazon.S3.Failure.refusal)
    }
}
