public import HTTP
public import HTTP_Router_Reply
import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Methods.Saml.Acs {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let provider: String
    }
}

extension Ory.Path.SelfService.Methods.Saml.Acs {
    public func callAsFunction(_ provider: String) -> Ory.Path.SelfService.Methods.Saml.Acs.Item { .init(contract: contract, provider: provider) }
}

extension Ory.Path.SelfService.Methods.Saml.Acs.Item {
    public func create(relayState: String, samlResponse: String) async throws(Ory.Failure) {
        _ = try await self.contract.selfService.methods.saml.acs.create(
            provider: self.provider,
            OryContracts2.SelfService.Methods.Saml.Acs.Request.Create(relayState: relayState, samlResponse: samlResponse)
        )
    }

    public func createReply(relayState: String, samlResponse: String) async throws(Ory.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.selfService.methods.saml.acs.create(
            provider: self.provider,
            OryContracts2.SelfService.Methods.Saml.Acs.Request.Create(relayState: relayState, samlResponse: samlResponse)
        )
    }
}
