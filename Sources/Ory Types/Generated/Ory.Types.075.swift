public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchVerifyApiKeysResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Ory.VerifyApiKeyResponse]?

        public init(results: [Ory.VerifyApiKeyResponse]? = nil) {
            self.results = results
        }
    }
}
