public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ConsentRequestOpenIDConnectContext: Hashable, Sendable, JSON.Coded {
        public var acrValues: [String]?
        public var display: String?
        public var idTokenHintClaims: JSON?
        public var loginHint: String?
        public var uiLocales: [String]?

        public init(acrValues: [String]? = nil, display: String? = nil, idTokenHintClaims: JSON? = nil, loginHint: String? = nil, uiLocales: [String]? = nil) {
            self.acrValues = acrValues
            self.display = display
            self.idTokenHintClaims = idTokenHintClaims
            self.loginHint = loginHint
            self.uiLocales = uiLocales
        }
    }
}
