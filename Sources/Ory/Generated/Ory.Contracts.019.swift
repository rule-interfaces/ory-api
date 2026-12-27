public import Ory_Types

extension Ory.Path.Admin.Identities {
    public struct By: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Identities {
    public var by: Ory.Path.Admin.Identities.By { .init(contract: contract) }
}
