public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateIssuedApiKeyResponse: Hashable, Sendable, JSON.Coded {
        public var issuedApiKey: Ory.IssuedApiKey?
        public var oldIssuedApiKey: Ory.IssuedApiKey?
        public var secret: String?

        public init(issuedApiKey: Ory.IssuedApiKey? = nil, oldIssuedApiKey: Ory.IssuedApiKey? = nil, secret: String? = nil) {
            self.issuedApiKey = issuedApiKey
            self.oldIssuedApiKey = oldIssuedApiKey
            self.secret = secret
        }
    }
}
