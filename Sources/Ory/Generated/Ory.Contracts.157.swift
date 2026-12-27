public import Ory_Types

extension Ory.Path.V2alpha1 {
    public struct DerivedKeys: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.V2alpha1 {
    public var derivedKeys: Ory.Path.V2alpha1.DerivedKeys { .init(contract: contract) }
}
