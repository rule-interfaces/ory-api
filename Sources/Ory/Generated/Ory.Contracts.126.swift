import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Methods.Saml {
    public struct Metadata: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Methods.Saml {
    public var metadata: Ory.Path.SelfService.Methods.Saml.Metadata { .init(contract: contract) }
}

extension Ory.Path.SelfService.Methods.Saml.Metadata {
    public func get() async throws(Ory.Failure) -> String { try await self.contract.selfService.methods.saml.metadata.get() }
}
