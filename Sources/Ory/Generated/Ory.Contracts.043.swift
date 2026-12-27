import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2.Auth.Sessions {
    public struct Login: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2.Auth.Sessions {
    public var login: Ory.Path.Admin.Oauth2.Auth.Sessions.Login { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Auth.Sessions.Login {
    public func delete(subject: String? = nil, sid: String? = nil) async throws(Ory.Failure) {
        try await self.contract.admin.oauth2.auth.sessions.login.delete(OryContracts1.Admin.Oauth2.Auth.Sessions.Login.Request.DeleteQuery(subject: subject, sid: sid))
    }
}
