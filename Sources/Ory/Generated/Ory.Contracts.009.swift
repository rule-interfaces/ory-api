public import Ory_Types

extension Ory.Path {
    public struct Admin: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var admin: Ory.Path.Admin { .init(contract: contract) }
}
