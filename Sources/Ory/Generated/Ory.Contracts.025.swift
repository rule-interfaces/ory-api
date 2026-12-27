import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Identities.Item {
    public struct Credential: Sendable {
        package let contract: OryContracts.API
        package let id: String
        package let type: String
    }
}

extension Ory.Path.Admin.Identities.Item {
    public func credential(_ type: String) -> Ory.Path.Admin.Identities.Item.Credential { .init(contract: contract, id: id, type: type) }
}

extension Ory.Path.Admin.Identities.Item.Credential {
    public func delete(identifier: String? = nil) async throws(Ory.Failure) {
        try await self.contract.admin.identities.credentials.delete(id: self.id, type: self.type, OryContracts1.Admin.Identities.Credentials.Request.DeleteQuery(identifier: identifier))
    }
}
