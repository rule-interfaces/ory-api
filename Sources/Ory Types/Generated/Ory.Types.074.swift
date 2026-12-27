public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyApiKeyRequest: Hashable, Sendable, JSON.Coded {
        public var credential: String?
        public var expectedAudiences: [String]?

        public init(credential: String? = nil, expectedAudiences: [String]? = nil) {
            self.credential = credential
            self.expectedAudiences = expectedAudiences
        }
    }
}
