public import HTTP
public import HTTP_Router_Reply
public import Ory_Contracts_2

extension Ory.Path {
    public struct Sessions: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var sessions: Ory.Path.Sessions { .init(contract: contract) }
}

extension Ory.Path.Sessions {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        xSessionToken: String? = nil,
        cookie: String? = nil
    ) async throws(Ory.Failure) -> [Ory.Session] {
        try await self.contract.sessions.list(
            OryContracts2.Sessions.Request.ListQuery(perPage: perPage, page: page, pageSize: pageSize, pageToken: pageToken),
            OryContracts2.Sessions.Request.ListHeaders(xSessionToken: xSessionToken, cookie: cookie)
        ).body
    }

    public func delete(xSessionToken: String? = nil, cookie: String? = nil) async throws(Ory.Failure) -> Ory.DeleteMySessionsCount {
        try await self.contract.sessions.delete(OryContracts2.Sessions.Request.DeleteHeaders(xSessionToken: xSessionToken, cookie: cookie))
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        xSessionToken: String? = nil,
        cookie: String? = nil
    ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts2.Sessions.Reply.ListHeaders, [Ory.Session]> {
        try await self.contract.sessions.list(
            OryContracts2.Sessions.Request.ListQuery(perPage: perPage, page: page, pageSize: pageSize, pageToken: pageToken),
            OryContracts2.Sessions.Request.ListHeaders(xSessionToken: xSessionToken, cookie: cookie)
        )
    }
}
