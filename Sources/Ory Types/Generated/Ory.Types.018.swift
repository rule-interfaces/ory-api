public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2LoginRequest: Hashable, Sendable, JSON.Coded {
        public var challenge: String
        public var client: Ory.OAuth2Client
        public var requestUrl: String
        public var skip: Bool
        public var subject: String
        public var oidcContext: Ory.OAuth2ConsentRequestOpenIDConnectContext?
        public var requestedAccessTokenAudience: [String]?
        public var requestedResources: [String]?
        public var requestedScope: [String]?
        public var sessionId: String?

        @inline(never)
        public init(
            challenge: String,
            client: Ory.OAuth2Client,
            requestUrl: String,
            skip: Bool,
            subject: String,
            oidcContext: Ory.OAuth2ConsentRequestOpenIDConnectContext? = nil,
            requestedAccessTokenAudience: [String]? = nil,
            requestedResources: [String]? = nil,
            requestedScope: [String]? = nil,
            sessionId: String? = nil
        ) {
            self.challenge = challenge
            self.client = client
            self.requestUrl = requestUrl
            self.skip = skip
            self.subject = subject
            self.oidcContext = oidcContext
            self.requestedAccessTokenAudience = requestedAccessTokenAudience
            self.requestedResources = requestedResources
            self.requestedScope = requestedScope
            self.sessionId = sessionId
        }
    }
}
