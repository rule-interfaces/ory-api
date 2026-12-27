import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests {
    public struct Logout: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests {
    public var logout: Ory.Path.Admin.Oauth2.Auth.Requests.Logout { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Logout {
    public func get(logoutChallenge: String) async throws(Ory.Failure) -> Ory.OAuth2LogoutRequest {
        try await self.contract.admin.oauth2.auth.requests.logout.get(OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Request.GetQuery(logoutChallenge: logoutChallenge))
    }
}
