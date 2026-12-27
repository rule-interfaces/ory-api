public import HTTP
public import HTTP_Router_Reply
public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Identities.Item {
    public struct Sessions: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Admin.Identities.Item {
    public var sessions: Ory.Path.Admin.Identities.Item.Sessions { .init(contract: contract, id: id) }
}

extension Ory.Path.Admin.Identities.Item.Sessions {
    public func list(perPage: Int64? = nil, page: Int64? = nil, pageSize: Int64? = nil, pageToken: String? = nil, active: Bool? = nil) async throws(Ory.Failure) -> [Ory.Session] {
        try await self.contract.admin.identities.sessions.list(
            id: self.id,
            OryContracts1.Admin.Identities.Sessions.Request.ListQuery(perPage: perPage, page: page, pageSize: pageSize, pageToken: pageToken, active: active)
        ).body
    }

    public func delete() async throws(Ory.Failure) { try await self.contract.admin.identities.sessions.delete(id: self.id) }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        active: Bool? = nil
    ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Admin.Identities.Sessions.Reply.ListHeaders, [Ory.Session]> {
        try await self.contract.admin.identities.sessions.list(
            id: self.id,
            OryContracts1.Admin.Identities.Sessions.Request.ListQuery(perPage: perPage, page: page, pageSize: pageSize, pageToken: pageToken, active: active)
        )
    }
}
