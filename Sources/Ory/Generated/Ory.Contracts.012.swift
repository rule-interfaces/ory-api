public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Clients.Item {
    public struct Lifespans: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Admin.Clients.Item {
    public var lifespans: Ory.Path.Admin.Clients.Item.Lifespans { .init(contract: contract, id: id) }
}

extension Ory.Path.Admin.Clients.Item.Lifespans {
    public func replace(
        _ query: OryContracts1.Admin.Clients.Lifespans.Request.ReplaceQuery,
        _ request: OryContracts1.Admin.Clients.Lifespans.Request.Replace
    ) async throws(Ory.Failure) -> Ory.OAuth2Client {
        try await self.contract.admin.clients.lifespans.replace(id: self.id, query, request)
    }
}
