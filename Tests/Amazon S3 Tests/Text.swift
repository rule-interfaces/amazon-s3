import Byte

func bytes(_ text: String) -> [Byte] { [Byte](utf8: text) }

func text(_ bytes: [Byte]?) -> String { String(decoding: bytes ?? [], as: UTF8.self) }

func printed(_ value: Any) -> [String] {
    var dumped = ""
    dump(value, to: &dumped)
    return [String(describing: value), String(reflecting: value), dumped]
}
