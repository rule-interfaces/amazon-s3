# Notice

`smithy.json` in this folder is Amazon's own model of the Simple Storage Service, copied unchanged from
`models/s3/service/2006-03-01/s3-2006-03-01.json` on `main` of https://github.com/aws/api-models-aws. The weekly update
(`.github/workflows/update.yml`) copies it again, from the address in `source.json`, so the history of the file says when
its copy was made. It is licensed under the Apache License 2.0, the text of which is in `LICENSE`; Amazon's notice is in
`NOTICE`. Both are unchanged from that repository; the update stops when one of them changes there.

`openapi.json` in this folder is a changed form of the model. [rule-codes/amazon-smithy](https://github.com/rule-codes/amazon-smithy)
writes it: the same operations, shapes and documentation as an OpenAPI description. `record.json` holds the names the
generator gave. The generated code in `Sources` is made from that description.

`profile.json` states two things that the model tells only in prose or not at all:

- `corrections`: `CopyObject`, `UploadPartCopy` and `CompleteMultipartUpload` can answer with status 200 and an error as
  the body, as the documentation of each in the model says.
- `streams`: `SelectObjectContent` ends with the event `End`, as the documentation of `EndEvent` in the model says.
