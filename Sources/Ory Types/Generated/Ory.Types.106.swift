public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityPatchResponse: Hashable, Sendable, JSON.Coded {
        public var action: Ory.IdentityPatchResponse.Action?
        public var error: JSON?
        public var identity: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var patchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            action: Ory.IdentityPatchResponse.Action? = nil,
            error: JSON? = nil,
            identity: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            patchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.action = action
            self.error = error
            self.identity = identity
            self.patchId = patchId
        }
    }
}

extension Ory.IdentityPatchResponse.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Ory.IdentityPatchResponse {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case error
        case other(String)
    }
}
