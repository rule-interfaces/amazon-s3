public import Amazon_S3

extension Amazon.S3 {
    public actor Holding {
        public private(set) var objects: [Amazon.S3.Key: [Byte]]
        private var attributes: [Amazon.S3.Key: Attributes] = [:]
        private let modified: Time.Instant
        private(set) var buckets: Int = 0
        private var uploads: [String: Upload] = [:]
        private var started: Int = 0

        public init(objects: [Amazon.S3.Key: [Byte]] = [:], modified: Time.Instant = .init(secondsSinceUnixEpoch: 0)) {
            self.objects = objects
            self.modified = modified
        }
    }
}

extension Amazon.S3.Holding {
    static var absent: Amazon.S3.Failure {
        .refused(Amazon.S3.Error(code: "NoSuchKey", message: "The specified key does not exist."), .notFound)
    }

    static var unknown: Amazon.S3.Failure {
        .refused(Amazon.S3.Error(code: "NoSuchUpload", message: "The specified upload does not exist."), .notFound)
    }
}

extension Amazon.S3.Holding {
    func write(_ bytes: [Byte], to key: Amazon.S3.Key) {
        objects[key] = bytes
        attributes[key] = nil
    }

    public func describe(_ key: Amazon.S3.Key, type: String?, user: [String: String] = [:]) {
        attributes[key] = Attributes(type: type, user: user)
    }

    func copy(_ source: Amazon.S3.Source, to key: Amazon.S3.Key) throws(Amazon.S3.Failure) {
        guard let bytes = objects[source.key] else { throw Self.absent }
        objects[key] = bytes
        attributes[key] = attributes[source.key]
    }

    func metadata(of key: Amazon.S3.Key) throws(Amazon.S3.Failure) -> Amazon.S3.Metadata {
        guard let bytes = objects[key] else { throw .refused(nil, .notFound) }
        let attributes = attributes[key]
        return Amazon.S3.Metadata(
            size: Cardinal(UInt(bytes.count)),
            type: attributes?.type ?? "binary/octet-stream",
            tag: Self.tag(bytes),
            modified: modified,
            user: attributes?.user ?? [:]
        )
    }

    static func tag(_ bytes: [Byte]) -> String {
        "\"" + Amazon.Signature.digest(bytes.map(\.bitPattern)).prefix(32) + "\""
    }

    func list(_ listing: Amazon.S3.Listing) -> Amazon.S3.Listing.Page {
        let prefix = listing.prefix ?? ""
        let limit = Int(clamping: listing.limit ?? 1_000)
        var entries: [Amazon.S3.Listing.Entry] = []
        var prefixes: [String] = []
        var last: String?
        for key in objects.keys.sorted(by: { $0.description.utf8.lexicographicallyPrecedes($1.description.utf8) }) {
            let name = key.description
            guard name.utf8.starts(with: prefix.utf8) else { continue }
            var group: String?
            if let delimiter = listing.delimiter, !delimiter.isEmpty {
                let rest = String(decoding: name.utf8.dropFirst(prefix.utf8.count), as: UTF8.self)
                if let found = rest.firstRange(of: delimiter) { group = prefix + rest[..<found.upperBound] }
            }
            let mark = group ?? name
            if let after = listing.continuation, !after.utf8.lexicographicallyPrecedes(mark.utf8) { continue }
            if let group, group == prefixes.last { continue }
            if entries.count + prefixes.count == limit { return .init(entries: entries, prefixes: prefixes, next: last) }
            if let group {
                prefixes.append(group)
            } else if let bytes = objects[key] {
                entries.append(.init(key: key, size: Cardinal(UInt(bytes.count)), tag: Self.tag(bytes), modified: modified))
            }
            last = mark
        }
        return .init(entries: entries, prefixes: prefixes)
    }

    func slice(_ key: Amazon.S3.Key, range: Amazon.S3.Range) throws(Amazon.S3.Failure) -> [Byte] {
        guard let bytes = objects[key] else { throw Self.absent }
        let offset = Int(clamping: Cardinal(range.offset))
        guard offset < bytes.count else {
            throw .refused(Amazon.S3.Error(code: "InvalidRange", message: "The requested range is not satisfiable"), .rangeNotSatisfiable)
        }
        return Array(bytes[offset..<min(bytes.count, offset + Int(clamping: range.count))])
    }

    func read(_ key: Amazon.S3.Key) throws(Amazon.S3.Failure) -> [Byte] {
        guard let bytes = objects[key] else { throw Self.absent }
        return bytes
    }

    func remove(_ key: Amazon.S3.Key) {
        objects[key] = nil
        attributes[key] = nil
    }

    func create() {
        buckets += 1
    }
}

extension Amazon.S3.Holding {
    func start(_ key: Amazon.S3.Key) -> Amazon.S3.Upload {
        started += 1
        let id = "upload-\(started)"
        uploads[id] = Upload(key: key)
        return Amazon.S3.Upload(key: key.description, id: id)
    }

    func send(_ bytes: [Byte], to upload: Amazon.S3.Upload, part number: Int) throws(Amazon.S3.Failure) -> String {
        guard uploads[upload.id]?.key.description == upload.key else { throw Self.unknown }
        let tag = "\"\(upload.id)-\(number)\""
        uploads[upload.id]?.parts[tag] = bytes
        return tag
    }

    func finish(_ upload: Amazon.S3.Upload, tags: [String]) throws(Amazon.S3.Failure) {
        guard let held = uploads[upload.id], held.key.description == upload.key else { throw Self.unknown }
        var bytes: [Byte] = []
        for tag in tags {
            guard let part = held.parts[tag] else {
                throw .refused(Amazon.S3.Error(code: "InvalidPart", message: "One or more of the specified parts could not be found."), .badRequest)
            }
            bytes += part
        }
        objects[held.key] = bytes
        attributes[held.key] = nil
        uploads[upload.id] = nil
    }

    func abandon(_ upload: Amazon.S3.Upload) throws(Amazon.S3.Failure) {
        guard uploads.removeValue(forKey: upload.id) != nil else { throw Self.unknown }
    }
}
