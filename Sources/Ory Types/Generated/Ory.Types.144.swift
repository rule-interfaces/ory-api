public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSettingsFlowWithPasswordMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var password: String
        public var csrfToken: String?
        public var transientPayload: JSON?

        public init(method: String, password: String, csrfToken: String? = nil, transientPayload: JSON? = nil) {
            self.method = method
            self.password = password
            self.csrfToken = csrfToken
            self.transientPayload = transientPayload
        }
    }
}
