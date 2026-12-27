public import Ory_Types

extension Ory.Path.Opl {
    public struct Syntax: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Opl {
    public var syntax: Ory.Path.Opl.Syntax { .init(contract: contract) }
}
