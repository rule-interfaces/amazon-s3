public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Amazon.S3 {
    public struct ObjectLockRetention: Hashable, Sendable, XML.Coded {
        public var mode: Amazon.S3.ObjectLockRetention.Mode?
        public var retainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var eventHold: Amazon.S3.ObjectLockRetention.EventHold?
        public var eventHoldDuration: Amazon.S3.EventHoldDuration?

        public init(
            mode: Amazon.S3.ObjectLockRetention.Mode? = nil,
            retainUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventHold: Amazon.S3.ObjectLockRetention.EventHold? = nil,
            eventHoldDuration: Amazon.S3.EventHoldDuration? = nil
        ) {
            self.mode = mode
            self.retainUntilDate = retainUntilDate
            self.eventHold = eventHold
            self.eventHoldDuration = eventHoldDuration
        }
    }
}

extension Amazon.S3.ObjectLockRetention.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOVERNANCE": .governance
            case "COMPLIANCE": .compliance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .governance: "GOVERNANCE"
        case .compliance: "COMPLIANCE"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.ObjectLockRetention.EventHold {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ON": .on
            case "OFF": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "ON"
        case .off: "OFF"
        case .other(let value): value
        }
    }
}

extension Amazon.S3.ObjectLockRetention {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    mode: try XML.Member("Mode", Amazon.S3.ObjectLockRetention.Mode.markup).optional(in: xml),
                    retainUntilDate: try XML.Member("RetainUntilDate", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml),
                    eventHold: try XML.Member("EventHold", Amazon.S3.ObjectLockRetention.EventHold.markup).optional(in: xml),
                    eventHoldDuration: try XML.Member("EventHoldDuration", Amazon.S3.EventHoldDuration.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Mode", Amazon.S3.ObjectLockRetention.Mode.markup).write(value.mode, into: &xml)
                try XML.Member("RetainUntilDate", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.retainUntilDate, into: &xml)
                try XML.Member("EventHold", Amazon.S3.ObjectLockRetention.EventHold.markup).write(value.eventHold, into: &xml)
                try XML.Member("EventHoldDuration", Amazon.S3.EventHoldDuration.markup).write(value.eventHoldDuration, into: &xml)
            }
        )
    }
}

extension Amazon.S3.ObjectLockRetention {
    public enum Mode: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case governance
        case compliance
        case other(String)
    }
}

extension Amazon.S3.ObjectLockRetention {
    public enum EventHold: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}
