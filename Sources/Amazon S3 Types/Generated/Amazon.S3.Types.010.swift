public import XML

extension Amazon.S3 {
    public enum AnalyticsFilter: Hashable, Sendable, XML.Coded {
        indirect case prefix(String)
        indirect case tag(Amazon.S3.Tag)
        indirect case and(Amazon.S3.AnalyticsAndOperator)
        case other(XML)
    }
}

extension Amazon.S3.AnalyticsFilter {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                if let value = try XML.Member("Prefix", String.markup).optional(in: xml) { return .prefix(value) }
                if let value = try XML.Member("Tag", Amazon.S3.Tag.markup).optional(in: xml) { return .tag(value) }
                if let value = try XML.Member("And", Amazon.S3.AnalyticsAndOperator.markup).optional(in: xml) { return .and(value) }
                return .other(xml)
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                switch value {
                case .prefix(let value): try XML.Member("Prefix", String.markup).write(value, into: &xml)
                case .tag(let value): try XML.Member("Tag", Amazon.S3.Tag.markup).write(value, into: &xml)
                case .and(let value): try XML.Member("And", Amazon.S3.AnalyticsAndOperator.markup).write(value, into: &xml)
                case .other(let value): try XML.markup.write(value, &xml)
                }
            }
        )
    }
}
