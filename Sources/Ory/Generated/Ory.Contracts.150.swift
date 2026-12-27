public import Ory_Types

extension Ory.Path.V2alpha1 {
    public struct Admin: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.V2alpha1 {
    public var admin: Ory.Path.V2alpha1.Admin { .init(contract: contract) }
}
