import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Methods.Saml {
    public struct AuthnRequest: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Methods.Saml {
    public var authnRequest: Ory.Path.SelfService.Methods.Saml.AuthnRequest { .init(contract: contract) }
}

extension Ory.Path.SelfService.Methods.Saml.AuthnRequest {
    public func get(token: String) async throws(Ory.Failure) -> String {
        try await self.contract.selfService.methods.saml.authnRequest.get(OryContracts2.SelfService.Methods.Saml.AuthnRequest.Request.GetQuery(token: token))
    }
}
