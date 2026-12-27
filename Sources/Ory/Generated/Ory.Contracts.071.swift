public import Coder
public import IETF_RFC_3339
public import JSON
import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Oauth2.Register {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Oauth2.Register {
    public func callAsFunction(_ id: String) -> Ory.Path.Oauth2.Register.Item { .init(contract: contract, id: id) }
}

extension Ory.Path.Oauth2.Register.Item {
    public func get() async throws(Ory.Failure) -> Ory.OAuth2Client { try await self.contract.oauth2.register.get(id: self.id) }

    public func replace(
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
    ) async throws(Ory.Failure) -> Ory.OAuth2Client {
        try await self.contract.oauth2.register.replace(
            id: self.id,
            OryContracts1.Oauth2.Register.Request.Replace(
                accessTokenStrategy: accessTokenStrategy,
                allowedCorsOrigins: allowedCorsOrigins,
                audience: audience,
                authorizationCodeGrantAccessTokenLifespan: authorizationCodeGrantAccessTokenLifespan,
                authorizationCodeGrantIdTokenLifespan: authorizationCodeGrantIdTokenLifespan,
                authorizationCodeGrantRefreshTokenLifespan: authorizationCodeGrantRefreshTokenLifespan,
                backchannelLogoutSessionRequired: backchannelLogoutSessionRequired,
                backchannelLogoutUri: backchannelLogoutUri,
                clientCredentialsGrantAccessTokenLifespan: clientCredentialsGrantAccessTokenLifespan,
                clientId: clientId,
                clientName: clientName,
                clientSecret: clientSecret,
                clientSecretExpiresAt: clientSecretExpiresAt,
                clientUri: clientUri,
                contacts: contacts,
                createdAt: createdAt,
                deviceAuthorizationGrantAccessTokenLifespan: deviceAuthorizationGrantAccessTokenLifespan,
                deviceAuthorizationGrantIdTokenLifespan: deviceAuthorizationGrantIdTokenLifespan,
                deviceAuthorizationGrantRefreshTokenLifespan: deviceAuthorizationGrantRefreshTokenLifespan,
                frontchannelLogoutSessionRequired: frontchannelLogoutSessionRequired,
                frontchannelLogoutUri: frontchannelLogoutUri,
                grantTypes: grantTypes,
                implicitGrantAccessTokenLifespan: implicitGrantAccessTokenLifespan,
                implicitGrantIdTokenLifespan: implicitGrantIdTokenLifespan,
                jwks: jwks,
                jwksUri: jwksUri,
                jwtBearerGrantAccessTokenLifespan: jwtBearerGrantAccessTokenLifespan,
                logoUri: logoUri,
                metadata: metadata,
                owner: owner,
                policyUri: policyUri,
                postLogoutRedirectUris: postLogoutRedirectUris,
                redirectUris: redirectUris,
                refreshTokenGrantAccessTokenLifespan: refreshTokenGrantAccessTokenLifespan,
                refreshTokenGrantIdTokenLifespan: refreshTokenGrantIdTokenLifespan,
                refreshTokenGrantRefreshTokenLifespan: refreshTokenGrantRefreshTokenLifespan,
                registrationAccessToken: registrationAccessToken,
                registrationClientUri: registrationClientUri,
                requestObjectSigningAlg: requestObjectSigningAlg,
                requestUris: requestUris,
                responseTypes: responseTypes,
                scope: scope,
                sectorIdentifierUri: sectorIdentifierUri,
                skipConsent: skipConsent,
                skipLogoutConsent: skipLogoutConsent,
                subjectType: subjectType,
                tokenEndpointAuthMethod: tokenEndpointAuthMethod,
                tokenEndpointAuthSigningAlg: tokenEndpointAuthSigningAlg,
                tosUri: tosUri,
                updatedAt: updatedAt,
                userinfoSignedResponseAlg: userinfoSignedResponseAlg
            )
        )
    }

    public func delete() async throws(Ory.Failure) { try await self.contract.oauth2.register.delete(id: self.id) }
}
