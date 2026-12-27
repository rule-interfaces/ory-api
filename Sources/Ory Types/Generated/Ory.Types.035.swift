import Coder_Macros
public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2TokenExchange: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?
        @Named("c_nonce_draft_00")
        public var cNonceDraft00: String?
        @Named("c_nonce_expires_in_draft_00")
        public var cNonceExpiresInDraft00: Int64?
        public var expiresIn: Int64?
        public var idToken: String?
        public var refreshToken: String?
        public var scope: String?
        public var tokenType: String?

        public init(
            accessToken: String? = nil,
            cNonceDraft00: String? = nil,
            cNonceExpiresInDraft00: Int64? = nil,
            expiresIn: Int64? = nil,
            idToken: String? = nil,
            refreshToken: String? = nil,
            scope: String? = nil,
            tokenType: String? = nil
        ) {
            self.accessToken = accessToken
            self.cNonceDraft00 = cNonceDraft00
            self.cNonceExpiresInDraft00 = cNonceExpiresInDraft00
            self.expiresIn = expiresIn
            self.idToken = idToken
            self.refreshToken = refreshToken
            self.scope = scope
            self.tokenType = tokenType
        }
    }
}
