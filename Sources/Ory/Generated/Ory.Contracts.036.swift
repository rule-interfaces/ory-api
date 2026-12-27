public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login {
    public struct Accept: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login {
    public var accept: Ory.Path.Admin.Oauth2.Auth.Requests.Login.Accept { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login.Accept {
    public func replace(
        _ query: OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Request.ReplaceQuery,
        _ request: OryContracts1.Admin.Oauth2.Auth.Requests.Login.Accept.Request.Replace
    ) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo {
        try await self.contract.admin.oauth2.auth.requests.login.accept.replace(query, request)
    }
}
