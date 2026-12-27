public import Ory_Types

extension Ory.Path {
    public struct Opl: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var opl: Ory.Path.Opl { .init(contract: contract) }
}
