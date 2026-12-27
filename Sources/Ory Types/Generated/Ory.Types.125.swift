public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLoginFlowWithPasswordMethod: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        public var method: String
        public var password: String
        public var csrfToken: String?
        public var passwordIdentifier: String?
        public var transientPayload: JSON?

        public init(identifier: String, method: String, password: String, csrfToken: String? = nil, passwordIdentifier: String? = nil, transientPayload: JSON? = nil) {
            self.identifier = identifier
            self.method = method
            self.password = password
            self.csrfToken = csrfToken
            self.passwordIdentifier = passwordIdentifier
            self.transientPayload = transientPayload
        }
    }
}
