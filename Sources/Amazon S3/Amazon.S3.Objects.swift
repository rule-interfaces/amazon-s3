public import Byte
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Amazon.S3 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Objects: Objects.Interface, Sendable {
        public protocol Interface {
            func list(_ listing: Amazon.S3.Listing) async throws(Amazon.S3.Failure) -> Amazon.S3.Listing.Page
            func copy(_ source: Amazon.S3.Source, to key: Amazon.S3.Key) async throws(Amazon.S3.Failure)
            func write(_ bytes: [Byte], to key: Amazon.S3.Key) async throws(Amazon.S3.Failure)
            func slice(_ key: Amazon.S3.Key, range: Amazon.S3.Range) async throws(Amazon.S3.Failure) -> [Byte]
            func metadata(of key: Amazon.S3.Key) async throws(Amazon.S3.Failure) -> Amazon.S3.Metadata
            func read(_ key: Amazon.S3.Key) async throws(Amazon.S3.Failure) -> [Byte]
            func remove(_ key: Amazon.S3.Key) async throws(Amazon.S3.Failure)
        }
    }
}

extension Amazon.S3.Objects: HTTP.Interface {}
