public import Ory_Types

extension Ory.Path.SelfService.Methods.Saml {
    public struct IdpInitiated: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Methods.Saml {
    public var idpInitiated: Ory.Path.SelfService.Methods.Saml.IdpInitiated { .init(contract: contract) }
}
