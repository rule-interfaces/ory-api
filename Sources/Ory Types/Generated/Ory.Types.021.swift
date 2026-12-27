public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntrospectedOAuth2Token: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var aud: [String]?
        public var clientId: String?
        public var cnf: Ory.IntrospectedOAuth2TokenConfirmation?
        public var exp: Int64?
        public var ext: JSON?
        public var iat: Int64?
        public var iss: String?
        public var nbf: Int64?
        public var obfuscatedSubject: String?
        public var scope: String?
        public var sub: String?
        public var tokenType: String?
        public var tokenUse: String?
        public var username: String?

        public init(
            active: Bool,
            aud: [String]? = nil,
            clientId: String? = nil,
            cnf: Ory.IntrospectedOAuth2TokenConfirmation? = nil,
            exp: Int64? = nil,
            ext: JSON? = nil,
            iat: Int64? = nil,
            iss: String? = nil,
            nbf: Int64? = nil,
            obfuscatedSubject: String? = nil,
            scope: String? = nil,
            sub: String? = nil,
            tokenType: String? = nil,
            tokenUse: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.aud = aud
            self.clientId = clientId
            self.cnf = cnf
            self.exp = exp
            self.ext = ext
            self.iat = iat
            self.iss = iss
            self.nbf = nbf
            self.obfuscatedSubject = obfuscatedSubject
            self.scope = scope
            self.sub = sub
            self.tokenType = tokenType
            self.tokenUse = tokenUse
            self.username = username
        }
    }
}
