public import XML

extension Amazon.S3 {
    public struct TargetObjectKeyFormat: Hashable, Sendable, XML.Coded {
        public var simplePrefix: XML?
        public var partitionedPrefix: Amazon.S3.PartitionedPrefix?

        public init(simplePrefix: XML? = nil, partitionedPrefix: Amazon.S3.PartitionedPrefix? = nil) {
            self.simplePrefix = simplePrefix
            self.partitionedPrefix = partitionedPrefix
        }
    }
}

extension Amazon.S3.TargetObjectKeyFormat {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    simplePrefix: try XML.Member("SimplePrefix", XML.markup).optional(in: xml),
                    partitionedPrefix: try XML.Member("PartitionedPrefix", Amazon.S3.PartitionedPrefix.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("SimplePrefix", XML.markup).write(value.simplePrefix, into: &xml)
                try XML.Member("PartitionedPrefix", Amazon.S3.PartitionedPrefix.markup).write(value.partitionedPrefix, into: &xml)
            }
        )
    }
}
