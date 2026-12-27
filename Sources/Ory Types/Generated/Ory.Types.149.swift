public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSettingsFlowWithWebAuthnMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var csrfToken: String?
        public var transientPayload: JSON?
        public var webauthnRegister: String?
        public var webauthnRegisterDisplayname: String?
        public var webauthnRemove: String?

        public init(
            method: String,
            csrfToken: String? = nil,
            transientPayload: JSON? = nil,
            webauthnRegister: String? = nil,
            webauthnRegisterDisplayname: String? = nil,
            webauthnRemove: String? = nil
        ) {
            self.method = method
            self.csrfToken = csrfToken
            self.transientPayload = transientPayload
            self.webauthnRegister = webauthnRegister
            self.webauthnRegisterDisplayname = webauthnRegisterDisplayname
            self.webauthnRemove = webauthnRemove
        }
    }
}
