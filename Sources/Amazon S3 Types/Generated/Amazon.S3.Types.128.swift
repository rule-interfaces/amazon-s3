public import XML

extension Amazon.S3 {
    public struct SelectParameters: Hashable, Sendable, XML.Coded {
        public var inputSerialization: Amazon.S3.InputSerialization
        public let expressionType: Amazon.S3.SelectParameters.ExpressionType
        public var expression: String
        public var outputSerialization: Amazon.S3.OutputSerialization

        public init(inputSerialization: Amazon.S3.InputSerialization, expression: String, outputSerialization: Amazon.S3.OutputSerialization) {
            self.inputSerialization = inputSerialization
            self.expression = expression
            self.outputSerialization = outputSerialization
            self.expressionType = .sql
        }

        private init(
            inputSerialization: Amazon.S3.InputSerialization,
            expressionType: Amazon.S3.SelectParameters.ExpressionType,
            expression: String,
            outputSerialization: Amazon.S3.OutputSerialization
        ) {
            self.inputSerialization = inputSerialization
            self.expressionType = expressionType
            self.expression = expression
            self.outputSerialization = outputSerialization
        }
    }
}

extension Amazon.S3.SelectParameters.ExpressionType {
    public var description: String { rawValue }
}

extension Amazon.S3.SelectParameters {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    inputSerialization: try XML.Member("InputSerialization", Amazon.S3.InputSerialization.markup).required(in: xml),
                    expressionType: try XML.Member("ExpressionType", Amazon.S3.SelectParameters.ExpressionType.markup).required(in: xml),
                    expression: try XML.Member("Expression", String.markup).required(in: xml),
                    outputSerialization: try XML.Member("OutputSerialization", Amazon.S3.OutputSerialization.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("InputSerialization", Amazon.S3.InputSerialization.markup).write(value.inputSerialization, into: &xml)
                try XML.Member("ExpressionType", Amazon.S3.SelectParameters.ExpressionType.markup).write(value.expressionType, into: &xml)
                try XML.Member("Expression", String.markup).write(value.expression, into: &xml)
                try XML.Member("OutputSerialization", Amazon.S3.OutputSerialization.markup).write(value.outputSerialization, into: &xml)
            }
        )
    }
}

extension Amazon.S3.SelectParameters {
    public enum ExpressionType: String, Hashable, Sendable, XML.Coded, CustomStringConvertible {
        case sql = "SQL"
    }
}
