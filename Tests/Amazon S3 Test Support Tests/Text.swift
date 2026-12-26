import Byte

func bytes(_ text: String) -> [Byte] { text.utf8.map(Byte.init(bitPattern:)) }

func text(_ bytes: [Byte]?) -> String { String(decoding: (bytes ?? []).map(\.bitPattern), as: UTF8.self) }
