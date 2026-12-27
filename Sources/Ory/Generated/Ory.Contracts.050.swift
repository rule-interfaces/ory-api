public import HTTP
public import HTTP_Router_Reply
public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin {
    public struct Sessions: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin {
    public var sessions: Ory.Path.Admin.Sessions { .init(contract: contract) }
}

extension Ory.Path.Admin.Sessions {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        active: Bool? = nil,
        expand: [OryContracts1.Admin.Sessions.Request.ListQuery.Expand]? = nil
    ) async throws(Ory.Failure) -> [Ory.Session] {
        try await self.contract.admin.sessions.list(OryContracts1.Admin.Sessions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, active: active, expand: expand)).body
    }

    public func manage(action: OryContracts1.Admin.Sessions.Request.Manage.Action, identities: [String]? = nil, sessions: [String]? = nil) async throws(Ory.Failure) -> Ory.ManageSessionsResponse {
        try await self.contract.admin.sessions.manage(OryContracts1.Admin.Sessions.Request.Manage(action: action, identities: identities, sessions: sessions))
    }

    public func listReply(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        active: Bool? = nil,
        expand: [OryContracts1.Admin.Sessions.Request.ListQuery.Expand]? = nil
    ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Admin.Sessions.Reply.ListHeaders, [Ory.Session]> {
        try await self.contract.admin.sessions.list(OryContracts1.Admin.Sessions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, active: active, expand: expand))
    }
}
