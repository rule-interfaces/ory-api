public import Ory_Types

extension Ory.Path {
    public struct WellKnown: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var wellKnown: Ory.Path.WellKnown { .init(contract: contract) }
}
