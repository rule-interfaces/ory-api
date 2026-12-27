public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLoginFlowWithPasskeyMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var csrfToken: String?
        public var passkeyLogin: String?
        public var transientPayload: JSON?

        public init(method: String, csrfToken: String? = nil, passkeyLogin: String? = nil, transientPayload: JSON? = nil) {
            self.method = method
            self.csrfToken = csrfToken
            self.passkeyLogin = passkeyLogin
            self.transientPayload = transientPayload
        }
    }
}
