public import HTTP
public import HTTP_Router_Reply
public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path {
    public struct Sessions: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var sessions: Ory.Path.Sessions { .init(contract: contract) }
}

extension Ory.Path.Sessions {
    public func list(_ query: OryContracts2.Sessions.Request.ListQuery, _ headers: OryContracts2.Sessions.Request.ListHeaders) async throws(Ory.Failure) -> [Ory.Session] {
        try await self.contract.sessions.list(query, headers).body
    }

    public func delete(xSessionToken: String? = nil, cookie: String? = nil) async throws(Ory.Failure) -> Ory.DeleteMySessionsCount {
        try await self.contract.sessions.delete(OryContracts2.Sessions.Request.DeleteHeaders(xSessionToken: xSessionToken, cookie: cookie))
    }

    public func listReply(
        _ query: OryContracts2.Sessions.Request.ListQuery,
        _ headers: OryContracts2.Sessions.Request.ListHeaders
    ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts2.Sessions.Reply.ListHeaders, [Ory.Session]> {
        try await self.contract.sessions.list(query, headers)
    }
}
