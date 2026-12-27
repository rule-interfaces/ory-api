public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateVerificationFlowWithCodeMethod: Hashable, Sendable, JSON.Coded {
        public var method: Ory.UpdateVerificationFlowWithCodeMethod.Method
        public var code: String?
        public var csrfToken: String?
        public var email: String?
        public var transientPayload: JSON?

        public init(method: Ory.UpdateVerificationFlowWithCodeMethod.Method, code: String? = nil, csrfToken: String? = nil, email: String? = nil, transientPayload: JSON? = nil) {
            self.method = method
            self.code = code
            self.csrfToken = csrfToken
            self.email = email
            self.transientPayload = transientPayload
        }
    }
}

extension Ory.UpdateVerificationFlowWithCodeMethod.Method {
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

extension Ory.UpdateVerificationFlowWithCodeMethod {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case link
        case code
        case other(String)
    }
}
