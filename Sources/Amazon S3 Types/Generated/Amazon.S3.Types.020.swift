public import XML

extension Amazon.S3 {
    public struct InventorySchedule: Hashable, Sendable, XML.Coded {
        public var frequency: Amazon.S3.InventorySchedule.Frequency

        public init(frequency: Amazon.S3.InventorySchedule.Frequency) {
            self.frequency = frequency
        }
    }
}

extension Amazon.S3.InventorySchedule.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Daily": .daily
            case "Weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "Daily"
        case .weekly: "Weekly"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.InventorySchedule {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    frequency: try XML.Member("Frequency", Amazon.S3.InventorySchedule.Frequency.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Frequency", Amazon.S3.InventorySchedule.Frequency.markup).write(value.frequency, into: &xml)
            }
        )
    }
}

extension Amazon.S3.InventorySchedule {
    public enum Frequency: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case other(String)
    }
}
