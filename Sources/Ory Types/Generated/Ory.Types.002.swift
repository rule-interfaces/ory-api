import Coder_Macros
public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcConfiguration: Hashable, Sendable, JSON.Coded {
        public var authorizationEndpoint: String
        public var deviceAuthorizationEndpoint: String
        public var idTokenSignedResponseAlg: [String]
        public var idTokenSigningAlgValuesSupported: [String]
        public var issuer: String
        public var jwksUri: String
        public var responseTypesSupported: [String]
        public var subjectTypesSupported: [String]
        public var tokenEndpoint: String
        public var userinfoSignedResponseAlg: [String]
        public var backchannelLogoutSessionSupported: Bool?
        public var backchannelLogoutSupported: Bool?
        public var claimsParameterSupported: Bool?
        public var claimsSupported: [String]?
        public var clientIdMetadataDocumentSupported: Bool?
        public var codeChallengeMethodsSupported: [String]?
        @Named("credentials_endpoint_draft_00")
        public var credentialsEndpointDraft00: String?
        @Named("credentials_supported_draft_00")
        public var credentialsSupportedDraft00: [Ory.CredentialSupportedDraft00]?
        public var dpopSigningAlgValuesSupported: [String]?
        public var endSessionEndpoint: String?
        public var frontchannelLogoutSessionSupported: Bool?
        public var frontchannelLogoutSupported: Bool?
        public var grantTypesSupported: [String]?
        public var registrationEndpoint: String?
        public var requestObjectSigningAlgValuesSupported: [String]?
        public var requestParameterSupported: Bool?
        public var requestUriParameterSupported: Bool?
        public var requireRequestUriRegistration: Bool?
        public var responseModesSupported: [String]?
        public var revocationEndpoint: String?
        public var revocationEndpointAuthMethodsSupported: [String]?
        public var revocationEndpointAuthSigningAlgValuesSupported: [String]?
        public var scopesSupported: [String]?
        public var tokenEndpointAuthMethodsSupported: [String]?
        public var tokenEndpointAuthSigningAlgValuesSupported: [String]?
        public var userinfoEndpoint: String?
        public var userinfoSigningAlgValuesSupported: [String]?

        public init(
            authorizationEndpoint: String,
            deviceAuthorizationEndpoint: String,
            idTokenSignedResponseAlg: [String],
            idTokenSigningAlgValuesSupported: [String],
            issuer: String,
            jwksUri: String,
            responseTypesSupported: [String],
            subjectTypesSupported: [String],
            tokenEndpoint: String,
            userinfoSignedResponseAlg: [String],
            backchannelLogoutSessionSupported: Bool? = nil,
            backchannelLogoutSupported: Bool? = nil,
            claimsParameterSupported: Bool? = nil,
            claimsSupported: [String]? = nil,
            clientIdMetadataDocumentSupported: Bool? = nil,
            codeChallengeMethodsSupported: [String]? = nil,
            credentialsEndpointDraft00: String? = nil,
            credentialsSupportedDraft00: [Ory.CredentialSupportedDraft00]? = nil,
            dpopSigningAlgValuesSupported: [String]? = nil,
            endSessionEndpoint: String? = nil,
            frontchannelLogoutSessionSupported: Bool? = nil,
            frontchannelLogoutSupported: Bool? = nil,
            grantTypesSupported: [String]? = nil,
            registrationEndpoint: String? = nil,
            requestObjectSigningAlgValuesSupported: [String]? = nil,
            requestParameterSupported: Bool? = nil,
            requestUriParameterSupported: Bool? = nil,
            requireRequestUriRegistration: Bool? = nil,
            responseModesSupported: [String]? = nil,
            revocationEndpoint: String? = nil,
            revocationEndpointAuthMethodsSupported: [String]? = nil,
            revocationEndpointAuthSigningAlgValuesSupported: [String]? = nil,
            scopesSupported: [String]? = nil,
            tokenEndpointAuthMethodsSupported: [String]? = nil,
            tokenEndpointAuthSigningAlgValuesSupported: [String]? = nil,
            userinfoEndpoint: String? = nil,
            userinfoSigningAlgValuesSupported: [String]? = nil
        ) {
            self.authorizationEndpoint = authorizationEndpoint
            self.deviceAuthorizationEndpoint = deviceAuthorizationEndpoint
            self.idTokenSignedResponseAlg = idTokenSignedResponseAlg
            self.idTokenSigningAlgValuesSupported = idTokenSigningAlgValuesSupported
            self.issuer = issuer
            self.jwksUri = jwksUri
            self.responseTypesSupported = responseTypesSupported
            self.subjectTypesSupported = subjectTypesSupported
            self.tokenEndpoint = tokenEndpoint
            self.userinfoSignedResponseAlg = userinfoSignedResponseAlg
            self.backchannelLogoutSessionSupported = backchannelLogoutSessionSupported
            self.backchannelLogoutSupported = backchannelLogoutSupported
            self.claimsParameterSupported = claimsParameterSupported
            self.claimsSupported = claimsSupported
            self.clientIdMetadataDocumentSupported = clientIdMetadataDocumentSupported
            self.codeChallengeMethodsSupported = codeChallengeMethodsSupported
            self.credentialsEndpointDraft00 = credentialsEndpointDraft00
            self.credentialsSupportedDraft00 = credentialsSupportedDraft00
            self.dpopSigningAlgValuesSupported = dpopSigningAlgValuesSupported
            self.endSessionEndpoint = endSessionEndpoint
            self.frontchannelLogoutSessionSupported = frontchannelLogoutSessionSupported
            self.frontchannelLogoutSupported = frontchannelLogoutSupported
            self.grantTypesSupported = grantTypesSupported
            self.registrationEndpoint = registrationEndpoint
            self.requestObjectSigningAlgValuesSupported = requestObjectSigningAlgValuesSupported
            self.requestParameterSupported = requestParameterSupported
            self.requestUriParameterSupported = requestUriParameterSupported
            self.requireRequestUriRegistration = requireRequestUriRegistration
            self.responseModesSupported = responseModesSupported
            self.revocationEndpoint = revocationEndpoint
            self.revocationEndpointAuthMethodsSupported = revocationEndpointAuthMethodsSupported
            self.revocationEndpointAuthSigningAlgValuesSupported = revocationEndpointAuthSigningAlgValuesSupported
            self.scopesSupported = scopesSupported
            self.tokenEndpointAuthMethodsSupported = tokenEndpointAuthMethodsSupported
            self.tokenEndpointAuthSigningAlgValuesSupported = tokenEndpointAuthSigningAlgValuesSupported
            self.userinfoEndpoint = userinfoEndpoint
            self.userinfoSigningAlgValuesSupported = userinfoSigningAlgValuesSupported
        }
    }
}
