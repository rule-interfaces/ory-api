public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageDispatch: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var messageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Ory.MessageDispatch.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var error: JSON?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            messageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Ory.MessageDispatch.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            error: JSON? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.messageId = messageId
            self.status = status
            self.updatedAt = updatedAt
            self.error = error
        }
    }
}

extension Ory.MessageDispatch.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .success: "success"
        case .other(let value): value
        }
    }
}

extension Ory.MessageDispatch {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case success
        case other(String)
    }
}
