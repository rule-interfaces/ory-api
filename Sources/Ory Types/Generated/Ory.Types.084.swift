public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListIssuedApiKeysResponse: Hashable, Sendable, JSON.Coded {
        public var issuedApiKeys: [Ory.IssuedApiKey]?
        public var nextPageToken: String?

        public init(issuedApiKeys: [Ory.IssuedApiKey]? = nil, nextPageToken: String? = nil) {
            self.issuedApiKeys = issuedApiKeys
            self.nextPageToken = nextPageToken
        }
    }
}
