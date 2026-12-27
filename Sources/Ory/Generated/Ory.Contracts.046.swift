public import Ory_Types

extension Ory.Path.Admin {
    public struct Recovery: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin {
    public var recovery: Ory.Path.Admin.Recovery { .init(contract: contract) }
}
