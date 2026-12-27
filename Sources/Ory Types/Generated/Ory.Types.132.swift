public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLoginFlowWithCodeMethod: Hashable, Sendable, JSON.Coded {
        public var csrfToken: String
        public var method: String
        public var address: String?
        public var code: String?
        public var identifier: String?
        public var resend: String?
        public var transientPayload: JSON?

        public init(csrfToken: String, method: String, address: String? = nil, code: String? = nil, identifier: String? = nil, resend: String? = nil, transientPayload: JSON? = nil) {
            self.csrfToken = csrfToken
            self.method = method
            self.address = address
            self.code = code
            self.identifier = identifier
            self.resend = resend
            self.transientPayload = transientPayload
        }
    }
}
