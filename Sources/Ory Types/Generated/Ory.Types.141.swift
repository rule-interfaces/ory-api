public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRegistrationFlowWithCodeMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var traits: JSON
        public var code: String?
        public var csrfToken: String?
        public var resend: String?
        public var transientPayload: JSON?

        public init(method: String, traits: JSON, code: String? = nil, csrfToken: String? = nil, resend: String? = nil, transientPayload: JSON? = nil) {
            self.method = method
            self.traits = traits
            self.code = code
            self.csrfToken = csrfToken
            self.resend = resend
            self.transientPayload = transientPayload
        }
    }
}
