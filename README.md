# amazon-s3

Amazon S3's API as one typed interface: each call is one value, printed as a signed request and read back.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-s3", branch: "main")`
- `.product(name: "Amazon S3", package: "amazon-s3")`
- `.product(name: "Amazon S3 HTTP Client", package: "amazon-s3")`
- `.product(name: "Amazon S3 Test Support", package: "amazon-s3")`

## Products

- `Amazon S3` (library)
- `Amazon S3 HTTP Client` (library)
- `Amazon S3 Test Support` (library)

## Traits

- `HTTPClient`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Amazon_S3

- `Amazon.S3` (enum)
- `Amazon.S3.API` (struct)
- `Amazon.S3.API.Interface` (protocol)
- `Amazon.S3.Bucket` (struct)
- `Amazon.S3.Bucket.Root` (struct)
- `Amazon.S3.Bucket.Root.Buffer` (typealias)
- `Amazon.S3.Bucket.Root.Failure` (typealias)
- `Amazon.S3.Bucket.Root.Input` (typealias)
- `Amazon.S3.Bucket.Root.Output` (typealias)
- `Amazon.S3.Buckets` (struct)
- `Amazon.S3.Buckets.Interface` (protocol)
- `Amazon.S3.Content` (struct)
- `Amazon.S3.Content.Body` (typealias)
- `Amazon.S3.Content.Buffer` (typealias)
- `Amazon.S3.Content.Failure` (typealias)
- `Amazon.S3.Content.Input` (typealias)
- `Amazon.S3.Content.Output` (typealias)
- `Amazon.S3.Error` (struct)
- `Amazon.S3.Failure` (enum)
- `Amazon.S3.Failure.Refusal` (struct)
- `Amazon.S3.Failure.Refusal.Body` (typealias)
- `Amazon.S3.Failure.Refusal.Buffer` (typealias)
- `Amazon.S3.Failure.Refusal.Failure` (typealias)
- `Amazon.S3.Failure.Refusal.Input` (typealias)
- `Amazon.S3.Failure.Refusal.Output` (typealias)
- `Amazon.S3.Key` (struct)
- `Amazon.S3.Key.Path` (struct)
- `Amazon.S3.Key.Path.Buffer` (typealias)
- `Amazon.S3.Key.Path.Failure` (typealias)
- `Amazon.S3.Key.Path.Input` (typealias)
- `Amazon.S3.Key.Path.Output` (typealias)
- `Amazon.S3.Length` (struct)
- `Amazon.S3.Length.Body` (typealias)
- `Amazon.S3.Length.Buffer` (typealias)
- `Amazon.S3.Length.Failure` (typealias)
- `Amazon.S3.Length.Input` (typealias)
- `Amazon.S3.Length.Output` (typealias)
- `Amazon.S3.Link` (struct)
- `Amazon.S3.Objects` (struct)
- `Amazon.S3.Objects.Interface` (protocol)
- `Amazon.S3.Range` (struct)
- `Amazon.S3.Ticket` (struct)
- `Amazon.S3.Upload` (struct)
- `Amazon.S3.Upload.Address` (struct)
- `Amazon.S3.Upload.Address.Buffer` (typealias)
- `Amazon.S3.Upload.Address.Failure` (typealias)
- `Amazon.S3.Upload.Address.Input` (typealias)
- `Amazon.S3.Upload.Address.Output` (typealias)
- `Amazon.S3.Upload.Completed` (struct)
- `Amazon.S3.Upload.Completed.Body` (typealias)
- `Amazon.S3.Upload.Completed.Buffer` (typealias)
- `Amazon.S3.Upload.Completed.Failure` (typealias)
- `Amazon.S3.Upload.Completed.Input` (typealias)
- `Amazon.S3.Upload.Completed.Output` (typealias)
- `Amazon.S3.Upload.Completion` (struct)
- `Amazon.S3.Upload.Completion.Body` (typealias)
- `Amazon.S3.Upload.Completion.Buffer` (typealias)
- `Amazon.S3.Upload.Completion.Failure` (typealias)
- `Amazon.S3.Upload.Completion.Input` (typealias)
- `Amazon.S3.Upload.Completion.Output` (typealias)
- `Amazon.S3.Upload.Initiation` (struct)
- `Amazon.S3.Upload.Initiation.Body` (typealias)
- `Amazon.S3.Upload.Initiation.Buffer` (typealias)
- `Amazon.S3.Upload.Initiation.Failure` (typealias)
- `Amazon.S3.Upload.Initiation.Input` (typealias)
- `Amazon.S3.Upload.Initiation.Output` (typealias)
- `Amazon.S3.Upload.Receipt` (struct)
- `Amazon.S3.Upload.Receipt.Body` (typealias)
- `Amazon.S3.Upload.Receipt.Buffer` (typealias)
- `Amazon.S3.Upload.Receipt.Failure` (typealias)
- `Amazon.S3.Upload.Receipt.Input` (typealias)
- `Amazon.S3.Upload.Receipt.Output` (typealias)
- `Amazon.S3.Uploads` (struct)
- `Amazon.S3.Uploads.Interface` (protocol)

### Amazon_S3_Test_Support

- `Amazon.S3.Holding` (class)

## Operations

### `Amazon.S3.Buckets`

- `create()`: `PUT /`

### `Amazon.S3.Objects`

- `write(_:to:)`: `PUT /`
- `slice(_:range:)`: `GET /`
- `size(of:)`: `HEAD /`
- `read(_:)`: `GET /`
- `remove(_:)`: `DELETE /`

### `Amazon.S3.Uploads`

- `start(_:)`: `POST /`
- `send(_:to:part:)`: `PUT /`
- `finish(_:tags:)`: `POST /`
- `abandon(_:)`: `DELETE /`
