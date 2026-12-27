public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRegistrationFlowWithPasskeyMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var traits: JSON
        public var csrfToken: String?
        public var passkeyRegister: String?
        public var transientPayload: JSON?

        public init(method: String, traits: JSON, csrfToken: String? = nil, passkeyRegister: String? = nil, transientPayload: JSON? = nil) {
            self.method = method
            self.traits = traits
            self.csrfToken = csrfToken
            self.passkeyRegister = passkeyRegister
            self.transientPayload = transientPayload
        }
    }
}
