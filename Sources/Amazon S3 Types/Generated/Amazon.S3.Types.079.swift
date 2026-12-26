public import XML

extension Amazon.S3 {
    public enum SelectObjectContentEventStream: Hashable, Sendable, XML.Coded {
        indirect case records(Amazon.S3.RecordsEvent)
        indirect case stats(Amazon.S3.StatsEvent)
        indirect case progress(Amazon.S3.ProgressEvent)
        indirect case cont(XML)
        indirect case end(XML)
        case other(XML)
    }
}

extension Amazon.S3.SelectObjectContentEventStream {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                if let value = try XML.Member("Records", Amazon.S3.RecordsEvent.markup).optional(in: xml) { return .records(value) }
                if let value = try XML.Member("Stats", Amazon.S3.StatsEvent.markup).optional(in: xml) { return .stats(value) }
                if let value = try XML.Member("Progress", Amazon.S3.ProgressEvent.markup).optional(in: xml) { return .progress(value) }
                if let value = try XML.Member("Cont", XML.markup).optional(in: xml) { return .cont(value) }
                if let value = try XML.Member("End", XML.markup).optional(in: xml) { return .end(value) }
                return .other(xml)
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                switch value {
                case .records(let value): try XML.Member("Records", Amazon.S3.RecordsEvent.markup).write(value, into: &xml)
                case .stats(let value): try XML.Member("Stats", Amazon.S3.StatsEvent.markup).write(value, into: &xml)
                case .progress(let value): try XML.Member("Progress", Amazon.S3.ProgressEvent.markup).write(value, into: &xml)
                case .cont(let value): try XML.Member("Cont", XML.markup).write(value, into: &xml)
                case .end(let value): try XML.Member("End", XML.markup).write(value, into: &xml)
                case .other(let value): try XML.markup.write(value, &xml)
                }
            }
        )
    }
}
