import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Clients.Item.Secrets {
    public struct Rotate: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Admin.Clients.Item.Secrets {
    public var rotate: Ory.Path.Admin.Clients.Item.Secrets.Rotate { .init(contract: contract, id: id) }
}

extension Ory.Path.Admin.Clients.Item.Secrets.Rotate {
    public func create(clientId: String? = nil, clientSecret: String? = nil) async throws(Ory.Failure) -> Ory.OAuth2Client {
        try await self.contract.admin.clients.secrets.rotate.create(
            id: self.id,
            OryContracts1.Admin.Clients.Secrets.Rotate.Request.CreateQuery(clientId: clientId),
            OryContracts1.Admin.Clients.Secrets.Rotate.Request.Create(clientSecret: clientSecret)
        )
    }

    public func delete(clientId: String? = nil) async throws(Ory.Failure) -> Ory.OAuth2Client {
        try await self.contract.admin.clients.secrets.rotate.delete(id: self.id, OryContracts1.Admin.Clients.Secrets.Rotate.Request.DeleteQuery(clientId: clientId))
    }
}
