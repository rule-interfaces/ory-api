public import Ory_Types

extension Ory.Path.SelfService.Methods.Saml {
    public struct Init: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Methods.Saml {
    public var `init`: Ory.Path.SelfService.Methods.Saml.Init { .init(contract: contract) }
}
