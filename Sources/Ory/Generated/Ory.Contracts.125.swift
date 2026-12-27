public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Methods.Saml.Init {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let provider: String
    }
}

extension Ory.Path.SelfService.Methods.Saml.Init {
    public func callAsFunction(_ provider: String) -> Ory.Path.SelfService.Methods.Saml.Init.Item { .init(contract: contract, provider: provider) }
}

extension Ory.Path.SelfService.Methods.Saml.Init.Item {
    public func get(flow: String, purpose: OryContracts2.SelfService.Methods.Saml.Init.Request.GetQuery.Purpose) async throws(Ory.Failure) -> String {
        try await self.contract.selfService.methods.saml.`init`.get(provider: self.provider, OryContracts2.SelfService.Methods.Saml.Init.Request.GetQuery(flow: flow, purpose: purpose))
    }

    public func create(flow: String, purpose: OryContracts2.SelfService.Methods.Saml.Init.Request.CreateQuery.Purpose) async throws(Ory.Failure) -> String {
        try await self.contract.selfService.methods.saml.`init`.create(provider: self.provider, OryContracts2.SelfService.Methods.Saml.Init.Request.CreateQuery(flow: flow, purpose: purpose))
    }
}
