public import Ory_Contracts_1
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
    public func create(_ headers: OryContracts1.Oauth2.Token.Request.CreateHeaders, _ request: OryContracts1.Oauth2.Token.Request.Create) async throws(Ory.Failure) -> Ory.OAuth2TokenExchange {
        try await self.contract.oauth2.token.create(headers, request)
    }
}
