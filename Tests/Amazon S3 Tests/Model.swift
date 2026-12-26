import Byte
import File_System
import IETF_RFC_3986
import IETF_RFC_8259

struct Model: Sendable {
    typealias Value = IETF.RFC.`8259`.Value

    let shapes: [String: Value]
}

extension Model {
    static let whole = Result { try Model() }

    init() throws {
        let folder = #filePath.split(separator: "/", omittingEmptySubsequences: false).dropLast(2).joined(separator: "/")
        let model = try IETF.RFC.`8259`.Decode.parse(try File(File.Path("\(folder)/Fixtures/smithy.json")).read.bytes())
        shapes = Dictionary(uniqueKeysWithValues: Self.members(model["shapes"]))
    }

    static func members(_ value: Value?) -> [(String, Value)] {
        (value?.object?.map { $0 } ?? []).map { (String($0.key), $0.value) }
    }

    static func trait(_ name: String, of value: Value?) -> Value? {
        value?["traits"]?["smithy.api#\(name)"]
    }

    static func text(_ value: Value) -> String {
        value.string ?? value.number.map { "\($0)" } ?? value.bool.map { "\($0)" } ?? ""
    }

    func target(of member: Value?) -> Value? { member?["target"]?.string.flatMap { shapes[$0] } }

    func operations() -> [(name: String, shape: Value)] {
        shapes.filter { $0.value["type"]?.string == "operation" }
            .map { (name: String($0.key.split(separator: "#").last ?? ""), shape: $0.value) }
            .sorted { $0.name < $1.name }
    }
}

extension Model {
    func markup(_ name: String, _ value: Value, of member: Value?) -> String {
        let shape = target(of: member)
        let isFlat = Self.trait("xmlFlattened", of: member) != nil
        if let array = value.array {
            let item = shape?["member"]
            let own = isFlat ? name : Self.trait("xmlName", of: item)?.string ?? "member"
            let items = array.map { markup(own, $0, of: item) }.joined()
            return isFlat ? items : "<\(name)>\(items)</\(name)>"
        }
        guard value.object != nil else { return "<\(name)>\(Self.escaped(Self.text(value)))</\(name)>" }
        var attributes = ""
        if let space = Self.trait("xmlNamespace", of: member) ?? Self.trait("xmlNamespace", of: shape), let address = space["uri"]?.string {
            attributes += " xmlns\(space["prefix"]?.string.map { ":\($0)" } ?? "")=\"\(address)\""
        }
        var content = ""
        for (key, held) in Self.members(value) {
            let part = shape?["members"]?[key]
            let own = Self.trait("xmlName", of: part)?.string ?? key
            if Self.trait("xmlAttribute", of: part) != nil {
                attributes += " \(own)=\"\(Self.escaped(Self.text(held)))\""
            } else {
                content += markup(own, held, of: part)
            }
        }
        return "<\(name)\(attributes)>\(content)</\(name)>"
    }

    static func escaped(_ text: String) -> String {
        text.replacing("&", with: "&amp;").replacing("<", with: "&lt;").replacing("\"", with: "&quot;")
    }

    static func encoded(_ text: String, keeping kept: IETF.RFC.`3986`.ByteSet = .unreserved) -> String {
        String(decoding: IETF.RFC.`3986`.percentEncode(text.utf8, allowing: kept), as: UTF8.self)
    }
}
