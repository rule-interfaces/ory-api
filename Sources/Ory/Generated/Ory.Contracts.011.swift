public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Clients {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Admin.Clients {
    public func callAsFunction(_ id: String) -> Ory.Path.Admin.Clients.Item { .init(contract: contract, id: id) }
}

extension Ory.Path.Admin.Clients.Item {
    public func get(clientId: String? = nil) async throws(Ory.Failure) -> Ory.OAuth2Client {
        try await self.contract.admin.clients.get(id: self.id, OryContracts1.Admin.Clients.Request.GetQuery(clientId: clientId))
    }

    public func replace(_ query: OryContracts1.Admin.Clients.Request.ReplaceQuery, _ request: OryContracts1.Admin.Clients.Request.Replace) async throws(Ory.Failure) -> Ory.OAuth2Client {
        try await self.contract.admin.clients.replace(id: self.id, query, request)
    }

    public func update(_ query: OryContracts1.Admin.Clients.Request.UpdateQuery, _ request: [Ory.JsonPatch]) async throws(Ory.Failure) -> Ory.OAuth2Client {
        try await self.contract.admin.clients.update(id: self.id, query, request)
    }

    public func delete(clientId: String? = nil) async throws(Ory.Failure) {
        try await self.contract.admin.clients.delete(id: self.id, OryContracts1.Admin.Clients.Request.DeleteQuery(clientId: clientId))
    }
}
