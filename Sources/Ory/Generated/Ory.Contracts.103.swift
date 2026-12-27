public import JSON
import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Schemas {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Schemas {
    public func callAsFunction(_ id: String) -> Ory.Path.Schemas.Item { .init(contract: contract, id: id) }
}

extension Ory.Path.Schemas.Item {
    public func get() async throws(Ory.Failure) -> JSON { try await self.contract.schemas.get(id: self.id) }
}
