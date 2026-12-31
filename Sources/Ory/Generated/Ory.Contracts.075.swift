import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Oauth2 {
    public struct Token: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Oauth2 {
    public var token: Ory.Path.Oauth2.Token { .init(contract: contract) }
}

extension Ory.Path.Oauth2.Token {
    public func create(
        grantType: String,
        assertion: String? = nil,
        audience: String? = nil,
        clientAssertion: String? = nil,
        clientAssertionType: String? = nil,
        clientId: String? = nil,
        clientSecret: String? = nil,
        code: String? = nil,
        codeVerifier: String? = nil,
        deviceCode: String? = nil,
        password: String? = nil,
        redirectUri: String? = nil,
        refreshToken: String? = nil,
        resource: [String]? = nil,
        scope: String? = nil,
        username: String? = nil,
        dpoP: String? = nil
    ) async throws(Ory.Failure) -> Ory.OAuth2TokenExchange {
        try await self.contract.oauth2.token.create(
            OryContracts1.Oauth2.Token.Request.CreateHeaders(dpoP: dpoP),
            OryContracts1.Oauth2.Token.Request.Create(
                grantType: grantType,
                assertion: assertion,
                audience: audience,
                clientAssertion: clientAssertion,
                clientAssertionType: clientAssertionType,
                clientId: clientId,
                clientSecret: clientSecret,
                code: code,
                codeVerifier: codeVerifier,
                deviceCode: deviceCode,
                password: password,
                redirectUri: redirectUri,
                refreshToken: refreshToken,
                resource: resource,
                scope: scope,
                username: username
            )
        )
    }
}
