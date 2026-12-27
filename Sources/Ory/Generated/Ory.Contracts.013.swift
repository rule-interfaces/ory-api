public import Ory_Types

extension Ory.Path.Admin.Clients.Item {
    public struct Secrets: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Admin.Clients.Item {
    public var secrets: Ory.Path.Admin.Clients.Item.Secrets { .init(contract: contract, id: id) }
}
