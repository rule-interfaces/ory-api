public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRegistrationFlowWithWebAuthnMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var traits: JSON
        public var csrfToken: String?
        public var transientPayload: JSON?
        public var webauthnRegister: String?
        public var webauthnRegisterDisplayname: String?

        public init(method: String, traits: JSON, csrfToken: String? = nil, transientPayload: JSON? = nil, webauthnRegister: String? = nil, webauthnRegisterDisplayname: String? = nil) {
            self.method = method
            self.traits = traits
            self.csrfToken = csrfToken
            self.transientPayload = transientPayload
            self.webauthnRegister = webauthnRegister
            self.webauthnRegisterDisplayname = webauthnRegisterDisplayname
        }
    }
}
