import Byte
import HTTP
import HTTP_Router
import IETF_RFC_3986
import IETF_RFC_8259
import IETF_RFC_9110
import Testing
import XML

struct Example: Sendable, CustomStringConvertible {
    let operation: String
    let title: String
    let request: HTTP.Router.Request
    let response: HTTP.Router.Response

    var description: String { "\(operation): \(title)" }
}

extension Example {
    static let date = "Thu, 15 Dec 2016 01:19:41 GMT"

    static func all() throws -> [Self] {
        let model = try Model.whole.get()
        var examples: [Self] = []
        for (name, shape) in model.operations() {
            for example in Model.trait("examples", of: shape)?.array ?? [] {
                examples.append(
                    Self(
                        operation: name,
                        title: example["title"]?.string ?? "",
                        request: try Self.request(shape, example["input"], in: model),
                        response: Self.response(shape, example["output"], in: model)
                    )
                )
            }
        }
        return examples
    }

    static func request(_ operation: Model.Value, _ input: Model.Value?, in model: Model) throws -> HTTP.Router.Request {
        let http = Model.trait("http", of: operation)
        let uri = (http?["uri"]?.string ?? "").split(separator: "?", maxSplits: 1).map(String.init)
        var path = uri.first ?? ""
        var query = uri.count > 1 ? [uri[1]] : []
        let shape = model.target(of: operation["input"])
        for (name, value) in Model.members(input) {
            let member = shape?["members"]?[name]
            if Model.trait("httpLabel", of: member) != nil {
                let text = Model.text(value).isEmpty ? "examplebucket" : Model.text(value)
                path = path.replacing("{\(name)}", with: Model.encoded(text))
                path = path.replacing("{\(name)+}", with: text.split(separator: "/").map { Model.encoded(String($0)) }.joined(separator: "/"))
            } else if let word = Model.trait("httpQuery", of: member)?.string {
                query.append("\(word)=\(Model.encoded(Model.text(value)))")
            }
        }
        let (headers, content) = parts(of: input, shape, in: model)
        let method = try #require(HTTP.Method(http?["method"]?.string ?? ""))
        return HTTP.Router.Request(
            method: method,
            target: try HTTP.Target(path + (query.isEmpty ? "" : "?" + query.joined(separator: "&"))),
            headers: .init(headers),
            content: content
        )
    }

    static func response(_ operation: Model.Value, _ output: Model.Value?, in model: Model) -> HTTP.Router.Response {
        let shape = model.target(of: operation["output"])
        var (headers, content) = parts(of: output, shape, in: model)
        if content == nil, let shape, let output {
            let held = Model.members(output).filter { name, _ in
                let member = shape["members"]?[name]
                return ["httpHeader", "httpPrefixHeaders", "httpPayload"].allSatisfy { Model.trait($0, of: member) == nil }
            }
            let isUnwrapped = operation["traits"]?["aws.customizations#s3UnwrappedXmlOutput"] != nil
            if isUnwrapped, let (name, value) = held.first {
                content = bytes(model.markup(name, value, of: shape["members"]?[name]))
                headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/xml")))
            } else if Model.members(shape["members"]).contains(where: { _, member in
                ["httpHeader", "httpPrefixHeaders", "httpPayload"].allSatisfy { Model.trait($0, of: member) == nil }
            }) {
                let id = operation["output"]?["target"]?.string?.split(separator: "#").last.map(String.init) ?? ""
                let name = Model.trait("xmlName", of: shape)?.string ?? id
                content = bytes(
                    "<\(name)>"
                        + held.map { name, value in
                            let member = shape["members"]?[name]
                            return model.markup(Model.trait("xmlName", of: member)?.string ?? name, value, of: member)
                        }.joined() + "</\(name)>"
                )
                headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/xml")))
            }
        }
        let isEmpty = Model.members(shape?["members"]).isEmpty
        let code = isEmpty ? 204 : Model.trait("http", of: operation)?["code"].map(Model.text).flatMap(Int.init) ?? 200
        return HTTP.Router.Response(status: .init(code), headers: .init(headers), content: content)
    }

    private static func parts(of value: Model.Value?, _ shape: Model.Value?, in model: Model) -> ([HTTP.Field], [Byte]?) {
        var headers: [HTTP.Field] = []
        var content: [Byte]?
        for (name, held) in Model.members(value) {
            let member = shape?["members"]?[name]
            if let word = Model.trait("httpHeader", of: member)?.string {
                let isDate = model.target(of: member)?["type"]?.string == "timestamp"
                let text = isDate ? Self.date : Model.text(held)
                if !text.isEmpty { headers.append(HTTP.Field(name: .init(unchecked: word), value: .init(unchecked: text))) }
            } else if let prefix = Model.trait("httpPrefixHeaders", of: member)?.string {
                for (key, text) in Model.members(held) {
                    headers.append(HTTP.Field(name: .init(unchecked: prefix + key), value: .init(unchecked: Model.text(text))))
                }
            } else if Model.trait("httpPayload", of: member) != nil {
                guard held.object != nil else {
                    content = bytes(Model.text(held))
                    continue
                }
                let target = member?["target"]?.string?.split(separator: "#").last.map(String.init) ?? name
                let root = Model.trait("xmlName", of: member)?.string ?? Model.trait("xmlName", of: model.target(of: member))?.string ?? target
                content = bytes(model.markup(root, held, of: member))
                headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/xml")))
            }
        }
        return (headers, content)
    }
}

extension Example {
    static func parts(of request: HTTP.Router.Request) throws -> [String] {
        let reference = (request.target.reference ?? "").split(separator: "?", maxSplits: 1).map(String.init)
        let query = reference.count > 1 ? reference[1].split(separator: "&").map { Self.decoded($0.hasSuffix("=") ? $0.dropLast() : $0) } : []
        return ["\(request.method) \(Self.decoded(Substring(reference.first ?? "")))"] + query.sorted()
            + (try parts(request.headers, request.content))
    }

    static func parts(of response: HTTP.Router.Response) throws -> [String] {
        ["\(response.status.code)"] + (try parts(response.headers, response.content))
    }

    private static func parts(_ headers: IETF.RFC.`9110`.Message.Headers, _ content: [Byte]?) throws -> [String] {
        let own = ["content-type: application/octet-stream", "content-type: text/plain"]
        let fields = headers.map { "\($0.name.description.lowercased()): \($0.value.description)" }.filter { field in !own.contains { field.hasPrefix($0) } }
        let body = text(content)
        return fields.sorted() + (body.hasPrefix("<") ? Self.flat(try XML.parse(body).root, at: "").sorted() : [body])
    }

    private static func decoded(_ text: Substring) -> String {
        String(decoding: IETF.RFC.`3986`.percentDecode(text.utf8), as: UTF8.self)
    }

    private static func flat(_ xml: XML, at path: String) -> [String] {
        let place = "\(path)/\(xml.element.name)"
        let attributes = xml.attributes.all.map { "\(place)@\($0.key)=\($0.value)" }
        let children = xml.children()
        guard !children.isEmpty else { return attributes + ["\(place)=\(String(xml))"] }
        var counts: [String: Int] = [:]
        return attributes
            + children.flatMap { child in
                let count = counts[child.element.name, default: 0]
                counts[child.element.name] = count + 1
                return flat(child, at: "\(place)[\(count)]")
            }
    }
}
