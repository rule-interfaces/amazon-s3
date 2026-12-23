public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110

extension Amazon.S3.Objects.Copy: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .put
        Amazon.S3.Source.Header()
        Amazon.S3.Key.Path()
    }

    public static var reply: HTTP.Reply.Answer<Amazon.S3.Source.Copied, Amazon.S3.Failure.Refusal> {
        .init(Amazon.S3.Source.Copied(), or: Amazon.S3.Failure.Refusal(withinSuccess: true))
    }
}
