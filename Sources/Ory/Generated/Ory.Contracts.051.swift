public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Sessions {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Admin.Sessions {
    public func callAsFunction(_ id: String) -> Ory.Path.Admin.Sessions.Item { .init(contract: contract, id: id) }
}

extension Ory.Path.Admin.Sessions.Item {
    public func get(expand: [OryContracts1.Admin.Sessions.Request.GetQuery.Expand]? = nil) async throws(Ory.Failure) -> Ory.Session {
        try await self.contract.admin.sessions.get(id: self.id, OryContracts1.Admin.Sessions.Request.GetQuery(expand: expand))
    }

    public func delete() async throws(Ory.Failure) { try await self.contract.admin.sessions.delete(id: self.id) }
}
