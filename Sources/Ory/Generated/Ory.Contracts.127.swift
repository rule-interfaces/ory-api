import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Methods.Saml.Metadata {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let provider: String
    }
}

extension Ory.Path.SelfService.Methods.Saml.Metadata {
    public func callAsFunction(_ provider: String) -> Ory.Path.SelfService.Methods.Saml.Metadata.Item { .init(contract: contract, provider: provider) }
}

extension Ory.Path.SelfService.Methods.Saml.Metadata.Item {
    public func get() async throws(Ory.Failure) -> String { try await self.contract.selfService.methods.saml.metadata.get(provider: self.provider) }
}
