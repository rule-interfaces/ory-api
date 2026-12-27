public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRegistrationFlowWithSamlMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var provider: String
        public var csrfToken: String?
        public var traits: JSON?
        public var transientPayload: JSON?

        public init(method: String, provider: String, csrfToken: String? = nil, traits: JSON? = nil, transientPayload: JSON? = nil) {
            self.method = method
            self.provider = provider
            self.csrfToken = csrfToken
            self.traits = traits
            self.transientPayload = transientPayload
        }
    }
}
