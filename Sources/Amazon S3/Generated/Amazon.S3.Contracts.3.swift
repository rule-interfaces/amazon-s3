public import Amazon_S3_Contracts_1
public import Amazon_S3_Types
public import Byte

extension Amazon.S3.Path {
    public struct ObjectLambda: Sendable {
        package let contract: AmazonS3Contracts.API
    }
}

extension Amazon.S3.Path {
    public var objectLambda: Amazon.S3.Path.ObjectLambda { .init(contract: contract) }
}

extension Amazon.S3.Path.ObjectLambda {
    public func writeGetObjectResponse(_ headers: AmazonS3Contracts1.ObjectLambda.Request.WriteGetObjectResponseHeaders, _ request: [Byte]) async throws(Amazon.S3.Failure) {
        try await self.contract.objectLambda.writeGetObjectResponse(headers, request)
    }
}
