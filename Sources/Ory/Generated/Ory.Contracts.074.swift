public import HTTP
public import HTTP_Router_Reply
public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Oauth2.Sessions {
    public struct Logout: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Oauth2.Sessions {
    public var logout: Ory.Path.Oauth2.Sessions.Logout { .init(contract: contract) }
}

extension Ory.Path.Oauth2.Sessions.Logout {
    public func get(
        idTokenHint: String? = nil,
        postLogoutRedirectUri: String? = nil,
        state: String? = nil,
        logoutVerifier: String? = nil
    ) async throws(Ory.Failure) -> OryContracts1.Oauth2.Sessions.Logout.Reply.GetReply {
        try await self.contract.oauth2.sessions.logout.get(
            OryContracts1.Oauth2.Sessions.Logout.Request.GetQuery(idTokenHint: idTokenHint, postLogoutRedirectUri: postLogoutRedirectUri, state: state, logoutVerifier: logoutVerifier)
        ).body
    }

    public func getReply(
        idTokenHint: String? = nil,
        postLogoutRedirectUri: String? = nil,
        state: String? = nil,
        logoutVerifier: String? = nil
    ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Oauth2.Sessions.Logout.Reply.GetHeaders, OryContracts1.Oauth2.Sessions.Logout.Reply.GetReply> {
        try await self.contract.oauth2.sessions.logout.get(
            OryContracts1.Oauth2.Sessions.Logout.Request.GetQuery(idTokenHint: idTokenHint, postLogoutRedirectUri: postLogoutRedirectUri, state: state, logoutVerifier: logoutVerifier)
        )
    }
}
