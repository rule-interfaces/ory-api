public import Ory_Types

extension Ory.Path {
    public struct SelfService: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var selfService: Ory.Path.SelfService { .init(contract: contract) }
}
