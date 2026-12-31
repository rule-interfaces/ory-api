import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Clients.Item {
    public struct Lifespans: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Admin.Clients.Item {
    public var lifespans: Ory.Path.Admin.Clients.Item.Lifespans { .init(contract: contract, id: id) }
}

extension Ory.Path.Admin.Clients.Item.Lifespans {
    public func replace(
        clientId: String? = nil,
        authorizationCodeGrantAccessTokenLifespan: String? = nil,
        authorizationCodeGrantIdTokenLifespan: String? = nil,
        authorizationCodeGrantRefreshTokenLifespan: String? = nil,
        clientCredentialsGrantAccessTokenLifespan: String? = nil,
        deviceAuthorizationGrantAccessTokenLifespan: String? = nil,
        deviceAuthorizationGrantIdTokenLifespan: String? = nil,
        deviceAuthorizationGrantRefreshTokenLifespan: String? = nil,
        implicitGrantAccessTokenLifespan: String? = nil,
        implicitGrantIdTokenLifespan: String? = nil,
        jwtBearerGrantAccessTokenLifespan: String? = nil,
        refreshTokenGrantAccessTokenLifespan: String? = nil,
        refreshTokenGrantIdTokenLifespan: String? = nil,
        refreshTokenGrantRefreshTokenLifespan: String? = nil
    ) async throws(Ory.Failure) -> Ory.OAuth2Client {
        try await self.contract.admin.clients.lifespans.replace(
            id: self.id,
            OryContracts1.Admin.Clients.Lifespans.Request.ReplaceQuery(clientId: clientId),
            OryContracts1.Admin.Clients.Lifespans.Request.Replace(
                authorizationCodeGrantAccessTokenLifespan: authorizationCodeGrantAccessTokenLifespan,
                authorizationCodeGrantIdTokenLifespan: authorizationCodeGrantIdTokenLifespan,
                authorizationCodeGrantRefreshTokenLifespan: authorizationCodeGrantRefreshTokenLifespan,
                clientCredentialsGrantAccessTokenLifespan: clientCredentialsGrantAccessTokenLifespan,
                deviceAuthorizationGrantAccessTokenLifespan: deviceAuthorizationGrantAccessTokenLifespan,
                deviceAuthorizationGrantIdTokenLifespan: deviceAuthorizationGrantIdTokenLifespan,
                deviceAuthorizationGrantRefreshTokenLifespan: deviceAuthorizationGrantRefreshTokenLifespan,
                implicitGrantAccessTokenLifespan: implicitGrantAccessTokenLifespan,
                implicitGrantIdTokenLifespan: implicitGrantIdTokenLifespan,
                jwtBearerGrantAccessTokenLifespan: jwtBearerGrantAccessTokenLifespan,
                refreshTokenGrantAccessTokenLifespan: refreshTokenGrantAccessTokenLifespan,
                refreshTokenGrantIdTokenLifespan: refreshTokenGrantIdTokenLifespan,
                refreshTokenGrantRefreshTokenLifespan: refreshTokenGrantRefreshTokenLifespan
            )
        )
    }
}
