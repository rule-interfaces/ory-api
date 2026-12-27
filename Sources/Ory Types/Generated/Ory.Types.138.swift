public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRegistrationFlowWithOidcMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var provider: String
        public var csrfToken: String?
        public var idToken: String?
        public var idTokenNonce: String?
        public var traits: JSON?
        public var transientPayload: JSON?
        public var upstreamParameters: JSON?

        public init(
            method: String,
            provider: String,
            csrfToken: String? = nil,
            idToken: String? = nil,
            idTokenNonce: String? = nil,
            traits: JSON? = nil,
            transientPayload: JSON? = nil,
            upstreamParameters: JSON? = nil
        ) {
            self.method = method
            self.provider = provider
            self.csrfToken = csrfToken
            self.idToken = idToken
            self.idTokenNonce = idTokenNonce
            self.traits = traits
            self.transientPayload = transientPayload
            self.upstreamParameters = upstreamParameters
        }
    }
}
