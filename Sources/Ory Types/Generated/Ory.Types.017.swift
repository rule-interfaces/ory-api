public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ConsentRequest: Hashable, Sendable, JSON.Coded {
        public var challenge: String
        public var acr: String?
        public var amr: [String]?
        public var client: Ory.OAuth2Client?
        public var consentRequestId: String?
        public var context: JSON?
        public var loginChallenge: String?
        public var loginSessionId: String?
        public var oidcContext: Ory.OAuth2ConsentRequestOpenIDConnectContext?
        public var requestUrl: String?
        public var requestedAccessTokenAudience: [String]?
        public var requestedResources: [String]?
        public var requestedScope: [String]?
        public var skip: Bool?
        public var subject: String?

        @inline(never)
        public init(
            challenge: String,
            acr: String? = nil,
            amr: [String]? = nil,
            client: Ory.OAuth2Client? = nil,
            consentRequestId: String? = nil,
            context: JSON? = nil,
            loginChallenge: String? = nil,
            loginSessionId: String? = nil,
            oidcContext: Ory.OAuth2ConsentRequestOpenIDConnectContext? = nil,
            requestUrl: String? = nil,
            requestedAccessTokenAudience: [String]? = nil,
            requestedResources: [String]? = nil,
            requestedScope: [String]? = nil,
            skip: Bool? = nil,
            subject: String? = nil
        ) {
            self.challenge = challenge
            self.acr = acr
            self.amr = amr
            self.client = client
            self.consentRequestId = consentRequestId
            self.context = context
            self.loginChallenge = loginChallenge
            self.loginSessionId = loginSessionId
            self.oidcContext = oidcContext
            self.requestUrl = requestUrl
            self.requestedAccessTokenAudience = requestedAccessTokenAudience
            self.requestedResources = requestedResources
            self.requestedScope = requestedScope
            self.skip = skip
            self.subject = subject
        }
    }
}
