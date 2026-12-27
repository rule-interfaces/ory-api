public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLoginFlowWithLookupSecretMethod: Hashable, Sendable, JSON.Coded {
        public var lookupSecret: String
        public var method: String
        public var csrfToken: String?
        public var transientPayload: JSON?

        public init(lookupSecret: String, method: String, csrfToken: String? = nil, transientPayload: JSON? = nil) {
            self.lookupSecret = lookupSecret
            self.method = method
            self.csrfToken = csrfToken
            self.transientPayload = transientPayload
        }
    }
}
