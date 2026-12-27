import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Requests.Logout {
    public struct Reject: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Logout {
    public var reject: Ory.Path.Admin.Oauth2.Auth.Requests.Logout.Reject { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Requests.Logout.Reject {
    public func replace(logoutChallenge: String) async throws(Ory.Failure) {
        try await self.contract.admin.oauth2.auth.requests.logout.reject.replace(OryContracts1.Admin.Oauth2.Auth.Requests.Logout.Reject.Request.ReplaceQuery(logoutChallenge: logoutChallenge))
    }
}
