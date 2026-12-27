public import Ory_Types

extension Ory.Path.SelfService.Methods {
    public struct Saml: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Methods {
    public var saml: Ory.Path.SelfService.Methods.Saml { .init(contract: contract) }
}
