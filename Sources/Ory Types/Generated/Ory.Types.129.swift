public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLoginFlowWithWebAuthnMethod: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        public var method: String
        public var csrfToken: String?
        public var transientPayload: JSON?
        public var webauthnLogin: String?

        public init(identifier: String, method: String, csrfToken: String? = nil, transientPayload: JSON? = nil, webauthnLogin: String? = nil) {
            self.identifier = identifier
            self.method = method
            self.csrfToken = csrfToken
            self.transientPayload = transientPayload
            self.webauthnLogin = webauthnLogin
        }
    }
}
