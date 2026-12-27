public import Ory_Types

extension Ory.Path {
    public struct V2alpha1: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var v2alpha1: Ory.Path.V2alpha1 { .init(contract: contract) }
}
