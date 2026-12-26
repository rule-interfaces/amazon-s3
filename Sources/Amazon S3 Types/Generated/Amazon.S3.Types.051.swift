public import XML

extension Amazon.S3 {
    public struct NotificationConfiguration: Hashable, Sendable, XML.Coded {
        public var topicConfigurations: [Amazon.S3.TopicConfiguration]?
        public var queueConfigurations: [Amazon.S3.QueueConfiguration]?
        public var lambdaFunctionConfigurations: [Amazon.S3.LambdaFunctionConfiguration]?
        public var eventBridgeConfiguration: XML?

        public init(
            topicConfigurations: [Amazon.S3.TopicConfiguration]? = nil,
            queueConfigurations: [Amazon.S3.QueueConfiguration]? = nil,
            lambdaFunctionConfigurations: [Amazon.S3.LambdaFunctionConfiguration]? = nil,
            eventBridgeConfiguration: XML? = nil
        ) {
            self.topicConfigurations = topicConfigurations
            self.queueConfigurations = queueConfigurations
            self.lambdaFunctionConfigurations = lambdaFunctionConfigurations
            self.eventBridgeConfiguration = eventBridgeConfiguration
        }
    }
}

extension Amazon.S3.NotificationConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    topicConfigurations: try XML.Member(each: "TopicConfiguration", Amazon.S3.TopicConfiguration.markup).optional(in: xml),
                    queueConfigurations: try XML.Member(each: "QueueConfiguration", Amazon.S3.QueueConfiguration.markup).optional(in: xml),
                    lambdaFunctionConfigurations: try XML.Member(each: "CloudFunctionConfiguration", Amazon.S3.LambdaFunctionConfiguration.markup).optional(in: xml),
                    eventBridgeConfiguration: try XML.Member("EventBridgeConfiguration", XML.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "TopicConfiguration", Amazon.S3.TopicConfiguration.markup).write(value.topicConfigurations, into: &xml)
                try XML.Member(each: "QueueConfiguration", Amazon.S3.QueueConfiguration.markup).write(value.queueConfigurations, into: &xml)
                try XML.Member(each: "CloudFunctionConfiguration", Amazon.S3.LambdaFunctionConfiguration.markup).write(value.lambdaFunctionConfigurations, into: &xml)
                try XML.Member("EventBridgeConfiguration", XML.markup).write(value.eventBridgeConfiguration, into: &xml)
            }
        )
    }
}
