public import Ory_Types

extension Ory.Path.Admin.Identities.By {
    public struct External: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Identities.By {
    public var external: Ory.Path.Admin.Identities.By.External { .init(contract: contract) }
}
