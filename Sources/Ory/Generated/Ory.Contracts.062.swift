public import Ory_Types

extension Ory.Path {
    public struct Elements: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var elements: Ory.Path.Elements { .init(contract: contract) }
}
