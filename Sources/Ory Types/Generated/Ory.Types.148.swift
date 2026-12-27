public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSettingsFlowWithTotpMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var csrfToken: String?
        public var totpCode: String?
        public var totpUnlink: Bool?
        public var transientPayload: JSON?

        public init(method: String, csrfToken: String? = nil, totpCode: String? = nil, totpUnlink: Bool? = nil, transientPayload: JSON? = nil) {
            self.method = method
            self.csrfToken = csrfToken
            self.totpCode = totpCode
            self.totpUnlink = totpUnlink
            self.transientPayload = transientPayload
        }
    }
}
