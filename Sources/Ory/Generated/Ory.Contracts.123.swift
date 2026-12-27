public import HTTP
public import HTTP_Router_Reply
import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Methods.Saml.IdpInitiated {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let provider: String
    }
}

extension Ory.Path.SelfService.Methods.Saml.IdpInitiated {
    public func callAsFunction(_ provider: String) -> Ory.Path.SelfService.Methods.Saml.IdpInitiated.Item { .init(contract: contract, provider: provider) }
}

extension Ory.Path.SelfService.Methods.Saml.IdpInitiated.Item {
    public func get(code: String) async throws(Ory.Failure) {
        _ = try await self.contract.selfService.methods.saml.idpInitiated.get(provider: self.provider, OryContracts2.SelfService.Methods.Saml.IdpInitiated.Request.GetQuery(code: code))
    }

    public func getReply(code: String) async throws(Ory.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.selfService.methods.saml.idpInitiated.get(provider: self.provider, OryContracts2.SelfService.Methods.Saml.IdpInitiated.Request.GetQuery(code: code))
    }
}
