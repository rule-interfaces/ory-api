public import Ory_Types

extension Ory.Path.Admin.Trust {
    public struct Grants: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Trust {
    public var grants: Ory.Path.Admin.Trust.Grants { .init(contract: contract) }
}
