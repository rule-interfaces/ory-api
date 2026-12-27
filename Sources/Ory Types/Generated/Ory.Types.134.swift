public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLoginFlowWithIdentifierFirstMethod: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        public var method: String
        public var csrfToken: String?
        public var transientPayload: JSON?

        public init(identifier: String, method: String, csrfToken: String? = nil, transientPayload: JSON? = nil) {
            self.identifier = identifier
            self.method = method
            self.csrfToken = csrfToken
            self.transientPayload = transientPayload
        }
    }
}
