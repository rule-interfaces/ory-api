public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRecoveryFlowWithCodeMethod: Hashable, Sendable, JSON.Coded {
        public var method: Ory.UpdateRecoveryFlowWithCodeMethod.Method
        public var code: String?
        public var csrfToken: String?
        public var email: String?
        public var recoveryAddress: String?
        public var recoveryConfirmAddress: String?
        public var recoverySelectAddress: String?
        public var screen: String?
        public var transientPayload: JSON?

        public init(
            method: Ory.UpdateRecoveryFlowWithCodeMethod.Method,
            code: String? = nil,
            csrfToken: String? = nil,
            email: String? = nil,
            recoveryAddress: String? = nil,
            recoveryConfirmAddress: String? = nil,
            recoverySelectAddress: String? = nil,
            screen: String? = nil,
            transientPayload: JSON? = nil
        ) {
            self.method = method
            self.code = code
            self.csrfToken = csrfToken
            self.email = email
            self.recoveryAddress = recoveryAddress
            self.recoveryConfirmAddress = recoveryConfirmAddress
            self.recoverySelectAddress = recoverySelectAddress
            self.screen = screen
            self.transientPayload = transientPayload
        }
    }
}

extension Ory.UpdateRecoveryFlowWithCodeMethod.Method {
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

extension Ory.UpdateRecoveryFlowWithCodeMethod {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case link
        case code
        case other(String)
    }
}
