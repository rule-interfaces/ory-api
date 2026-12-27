public import Ory_Types

extension Ory.Path.SelfService.Methods.Saml {
    public struct Acs: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Methods.Saml {
    public var acs: Ory.Path.SelfService.Methods.Saml.Acs { .init(contract: contract) }
}
