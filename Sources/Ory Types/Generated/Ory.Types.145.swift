public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSettingsFlowWithProfileMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var traits: JSON
        public var csrfToken: String?
        public var transientPayload: JSON?

        public init(method: String, traits: JSON, csrfToken: String? = nil, transientPayload: JSON? = nil) {
            self.method = method
            self.traits = traits
            self.csrfToken = csrfToken
            self.transientPayload = transientPayload
        }
    }
}
