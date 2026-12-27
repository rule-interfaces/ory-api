public import Ory_Types

extension Ory.Path.Admin.Identities.Item {
    public struct Credentials: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Admin.Identities.Item {
    public var credentials: Ory.Path.Admin.Identities.Item.Credentials { .init(contract: contract, id: id) }
}
