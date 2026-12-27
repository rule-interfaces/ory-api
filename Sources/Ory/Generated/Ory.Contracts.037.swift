public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login {
    public struct Reject: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login {
    public var reject: Ory.Path.Admin.Oauth2.Auth.Requests.Login.Reject { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Login.Reject {
    public func replace(
        _ query: OryContracts1.Admin.Oauth2.Auth.Requests.Login.Reject.Request.ReplaceQuery,
        _ request: OryContracts1.Admin.Oauth2.Auth.Requests.Login.Reject.Request.Replace
    ) async throws(Ory.Failure) -> Ory.OAuth2RedirectTo {
        try await self.contract.admin.oauth2.auth.requests.login.reject.replace(query, request)
    }
}
