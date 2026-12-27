public import Ory_Types

extension Ory.Path.Admin {
    public struct Keys: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin {
    public var keys: Ory.Path.Admin.Keys { .init(contract: contract) }
}
