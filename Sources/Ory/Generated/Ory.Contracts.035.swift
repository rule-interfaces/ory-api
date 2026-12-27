import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests {
    public struct Login: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests {
    public var login: Ory.Path.Admin.Oauth2.Auth.Requests.Login { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login {
    public func get(loginChallenge: String) async throws(Ory.Failure) -> Ory.OAuth2LoginRequest {
        try await self.contract.admin.oauth2.auth.requests.login.get(OryContracts1.Admin.Oauth2.Auth.Requests.Login.Request.GetQuery(loginChallenge: loginChallenge))
    }
}
