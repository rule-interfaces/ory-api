import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests.Logout {
    public struct Accept: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Logout {
    public var accept: Ory.Path.Admin.Oauth2.Auth.Requests.Logout.Accept { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Logout.Accept {
    public func replace(logoutChallenge: String) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo {
        try await self.contract.admin.oauth2.auth.requests.logout.accept.replace(OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Accept.Request.ReplaceQuery(logoutChallenge: logoutChallenge))
    }
}
