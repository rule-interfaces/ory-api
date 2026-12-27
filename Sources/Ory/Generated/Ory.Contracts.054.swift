public import Ory_Types

extension Ory.Path.Admin {
    public struct Trust: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin {
    public var trust: Ory.Path.Admin.Trust { .init(contract: contract) }
}
