public import IETF_RFC_9110

extension Amazon.S3 {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, reason: Reason?)
        case unreachable
        case unreadable
    }
}
