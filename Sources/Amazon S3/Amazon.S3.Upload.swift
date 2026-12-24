extension Amazon.S3 {
    @frozen
    public struct Upload: Hashable {
        public let key: String
        public let id: String

        public init(key: String, id: String) {
            self.key = key
            self.id = id
        }
    }
}

extension Amazon.S3.Upload {
    public static let least = 5_242_880

    public static func completion(of tags: [String]) -> String {
        var text = ""
        text.reserveCapacity(length(completing: tags))
        completion(of: tags, into: &text)
        return text
    }

    static func length(completing tags: [String]) -> Int {
        tags.reduce(51) { $0 + 64 + 6 * $1.utf8.count }
    }

    static func completion(of tags: [String], into result: inout some TextOutputStream) {
        result.write("<CompleteMultipartUpload>")
        for (index, tag) in tags.enumerated() {
            result.write("<Part><PartNumber>")
            result.write(String(index + 1))
            result.write("</PartNumber><ETag>")
            escape(tag, into: &result)
            result.write("</ETag></Part>")
        }
        result.write("</CompleteMultipartUpload>")
    }

    static func index<Bytes: Swift.Collection<UInt8>>(of mark: String, in bytes: Bytes, from start: Bytes.Index) -> Bytes.Index? {
        guard !mark.isEmpty else { return nil }
        var index = start
        while index != bytes.endIndex {
            if bytes[index...].starts(with: mark.utf8) { return index }
            bytes.formIndex(after: &index)
        }
        return nil
    }

    static func escaped(_ text: String) -> String {
        var result = ""
        escape(text, into: &result)
        return result
    }

    static func escape(_ text: String, into result: inout some TextOutputStream) {
        for character in text {
            switch character {
            case "&": result.write("&amp;")
            case "<": result.write("&lt;")
            case ">": result.write("&gt;")
            case "\"": result.write("&quot;")
            case "\r": result.write("&#13;")
            case "\r\n": result.write("&#13;\n")
            default: result.write(String(character))
            }
        }
    }
}
