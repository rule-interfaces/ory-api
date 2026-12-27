import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Courier.Messages {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Admin.Courier.Messages {
    public func callAsFunction(_ id: String) -> Ory.Path.Admin.Courier.Messages.Item { .init(contract: contract, id: id) }
}

extension Ory.Path.Admin.Courier.Messages.Item {
    public func get() async throws(Ory.Failure) -> Ory.Message { try await self.contract.admin.courier.messages.get(id: self.id) }
}
