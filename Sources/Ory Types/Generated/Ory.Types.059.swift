public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFedcmFlowResponse: Hashable, Sendable, JSON.Coded {
        public var csrfToken: String?
        public var providers: [Ory.Provider]?

        public init(csrfToken: String? = nil, providers: [Ory.Provider]? = nil) {
            self.csrfToken = csrfToken
            self.providers = providers
        }
    }
}
