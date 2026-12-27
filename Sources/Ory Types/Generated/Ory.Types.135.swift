public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRecoveryFlowWithLinkMethod: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var method: Ory.UpdateRecoveryFlowWithLinkMethod.Method
        public var csrfToken: String?
        public var transientPayload: JSON?

        public init(email: String, method: Ory.UpdateRecoveryFlowWithLinkMethod.Method, csrfToken: String? = nil, transientPayload: JSON? = nil) {
            self.email = email
            self.method = method
            self.csrfToken = csrfToken
            self.transientPayload = transientPayload
        }
    }
}

extension Ory.UpdateRecoveryFlowWithLinkMethod.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "link": .link
            case "code": .code
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .link: "link"
        case .code: "code"
        case .other(let value): value
        }
    }
}

extension Ory.UpdateRecoveryFlowWithLinkMethod {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case link
        case code
        case other(String)
    }
}
