public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLoginFlowWithTotpMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var totpCode: String
        public var csrfToken: String?
        public var transientPayload: JSON?

        public init(method: String, totpCode: String, csrfToken: String? = nil, transientPayload: JSON? = nil) {
            self.method = method
            self.totpCode = totpCode
            self.csrfToken = csrfToken
            self.transientPayload = transientPayload
        }
    }
}
