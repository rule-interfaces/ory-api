public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2Client: Hashable, Sendable, JSON.Coded {
        public var accessTokenStrategy: String?
        public var allowedCorsOrigins: [String]?
        public var audience: [String]?
        public var authorizationCodeGrantAccessTokenLifespan: String?
        public var authorizationCodeGrantIdTokenLifespan: String?
        public var authorizationCodeGrantRefreshTokenLifespan: String?
        public var backchannelLogoutSessionRequired: Bool?
        public var backchannelLogoutUri: String?
        public var clientCredentialsGrantAccessTokenLifespan: String?
        public var clientId: String?
        public var clientName: String?
        public var clientSecret: String?
        public var clientSecretExpiresAt: Int64?
        public var clientUri: String?
        public var contacts: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deviceAuthorizationGrantAccessTokenLifespan: String?
        public var deviceAuthorizationGrantIdTokenLifespan: String?
        public var deviceAuthorizationGrantRefreshTokenLifespan: String?
        public var frontchannelLogoutSessionRequired: Bool?
        public var frontchannelLogoutUri: String?
        public var grantTypes: [String]?
        public var implicitGrantAccessTokenLifespan: String?
        public var implicitGrantIdTokenLifespan: String?
        public var jwks: Ory.JsonWebKeySet?
        public var jwksUri: String?
        public var jwtBearerGrantAccessTokenLifespan: String?
        public var logoUri: String?
        public var metadata: JSON?
        public var owner: String?
        public var policyUri: String?
        public var postLogoutRedirectUris: [String]?
        public var redirectUris: [String]?
        public var refreshTokenGrantAccessTokenLifespan: String?
        public var refreshTokenGrantIdTokenLifespan: String?
        public var refreshTokenGrantRefreshTokenLifespan: String?
        public var registrationAccessToken: String?
        public var registrationClientUri: String?
        public var requestObjectSigningAlg: String?
        public var requestUris: [String]?
        public var responseTypes: [String]?
        public var scope: String?
        public var sectorIdentifierUri: String?
        public var skipConsent: Bool?
        public var skipLogoutConsent: Bool?
        public var subjectType: String?
        public var tokenEndpointAuthMethod: String?
        public var tokenEndpointAuthSigningAlg: String?
        public var tosUri: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userinfoSignedResponseAlg: String?

        @inline(never)
        public init(
            accessTokenStrategy: String? = nil,
            allowedCorsOrigins: [String]? = nil,
            audience: [String]? = nil,
            authorizationCodeGrantAccessTokenLifespan: String? = nil,
            authorizationCodeGrantIdTokenLifespan: String? = nil,
            authorizationCodeGrantRefreshTokenLifespan: String? = nil,
            backchannelLogoutSessionRequired: Bool? = nil,
            backchannelLogoutUri: String? = nil,
            clientCredentialsGrantAccessTokenLifespan: String? = nil,
            clientId: String? = nil,
            clientName: String? = nil,
            clientSecret: String? = nil,
            clientSecretExpiresAt: Int64? = nil,
            clientUri: String? = nil,
            contacts: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deviceAuthorizationGrantAccessTokenLifespan: String? = nil,
            deviceAuthorizationGrantIdTokenLifespan: String? = nil,
            deviceAuthorizationGrantRefreshTokenLifespan: String? = nil,
            frontchannelLogoutSessionRequired: Bool? = nil,
            frontchannelLogoutUri: String? = nil,
            grantTypes: [String]? = nil,
            implicitGrantAccessTokenLifespan: String? = nil,
            implicitGrantIdTokenLifespan: String? = nil,
            jwks: Ory.JsonWebKeySet? = nil,
            jwksUri: String? = nil,
            jwtBearerGrantAccessTokenLifespan: String? = nil,
            logoUri: String? = nil,
            metadata: JSON? = nil,
            owner: String? = nil,
            policyUri: String? = nil,
            postLogoutRedirectUris: [String]? = nil,
            redirectUris: [String]? = nil,
            refreshTokenGrantAccessTokenLifespan: String? = nil,
            refreshTokenGrantIdTokenLifespan: String? = nil,
            refreshTokenGrantRefreshTokenLifespan: String? = nil,
            registrationAccessToken: String? = nil,
            registrationClientUri: String? = nil,
            requestObjectSigningAlg: String? = nil,
            requestUris: [String]? = nil,
            responseTypes: [String]? = nil,
            scope: String? = nil,
            sectorIdentifierUri: String? = nil,
            skipConsent: Bool? = nil,
            skipLogoutConsent: Bool? = nil,
            subjectType: String? = nil,
            tokenEndpointAuthMethod: String? = nil,
            tokenEndpointAuthSigningAlg: String? = nil,
            tosUri: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userinfoSignedResponseAlg: String? = nil
        ) {
            self.accessTokenStrategy = accessTokenStrategy
            self.allowedCorsOrigins = allowedCorsOrigins
            self.audience = audience
            self.authorizationCodeGrantAccessTokenLifespan = authorizationCodeGrantAccessTokenLifespan
            self.authorizationCodeGrantIdTokenLifespan = authorizationCodeGrantIdTokenLifespan
            self.authorizationCodeGrantRefreshTokenLifespan = authorizationCodeGrantRefreshTokenLifespan
            self.backchannelLogoutSessionRequired = backchannelLogoutSessionRequired
            self.backchannelLogoutUri = backchannelLogoutUri
            self.clientCredentialsGrantAccessTokenLifespan = clientCredentialsGrantAccessTokenLifespan
            self.clientId = clientId
            self.clientName = clientName
            self.clientSecret = clientSecret
            self.clientSecretExpiresAt = clientSecretExpiresAt
            self.clientUri = clientUri
            self.contacts = contacts
            self.createdAt = createdAt
            self.deviceAuthorizationGrantAccessTokenLifespan = deviceAuthorizationGrantAccessTokenLifespan
            self.deviceAuthorizationGrantIdTokenLifespan = deviceAuthorizationGrantIdTokenLifespan
            self.deviceAuthorizationGrantRefreshTokenLifespan = deviceAuthorizationGrantRefreshTokenLifespan
            self.frontchannelLogoutSessionRequired = frontchannelLogoutSessionRequired
            self.frontchannelLogoutUri = frontchannelLogoutUri
            self.grantTypes = grantTypes
            self.implicitGrantAccessTokenLifespan = implicitGrantAccessTokenLifespan
            self.implicitGrantIdTokenLifespan = implicitGrantIdTokenLifespan
            self.jwks = jwks
            self.jwksUri = jwksUri
            self.jwtBearerGrantAccessTokenLifespan = jwtBearerGrantAccessTokenLifespan
            self.logoUri = logoUri
            self.metadata = metadata
            self.owner = owner
            self.policyUri = policyUri
            self.postLogoutRedirectUris = postLogoutRedirectUris
            self.redirectUris = redirectUris
            self.refreshTokenGrantAccessTokenLifespan = refreshTokenGrantAccessTokenLifespan
            self.refreshTokenGrantIdTokenLifespan = refreshTokenGrantIdTokenLifespan
            self.refreshTokenGrantRefreshTokenLifespan = refreshTokenGrantRefreshTokenLifespan
            self.registrationAccessToken = registrationAccessToken
            self.registrationClientUri = registrationClientUri
            self.requestObjectSigningAlg = requestObjectSigningAlg
            self.requestUris = requestUris
            self.responseTypes = responseTypes
            self.scope = scope
            self.sectorIdentifierUri = sectorIdentifierUri
            self.skipConsent = skipConsent
            self.skipLogoutConsent = skipLogoutConsent
            self.subjectType = subjectType
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.tokenEndpointAuthSigningAlg = tokenEndpointAuthSigningAlg
            self.tosUri = tosUri
            self.updatedAt = updatedAt
            self.userinfoSignedResponseAlg = userinfoSignedResponseAlg
        }
    }
}
