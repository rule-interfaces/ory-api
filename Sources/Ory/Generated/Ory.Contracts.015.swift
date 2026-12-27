public import Ory_Types

extension Ory.Path.Admin {
    public struct Courier: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin {
    public var courier: Ory.Path.Admin.Courier { .init(contract: contract) }
}
