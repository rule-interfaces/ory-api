public import JSON
import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.FedCm {
    public struct Token: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.FedCm {
    public var token: Ory.Path.SelfService.FedCm.Token { .init(contract: contract) }
}

extension Ory.Path.SelfService.FedCm.Token {
    public func update(csrfToken: String, token: String, nonce: String? = nil, transientPayload: JSON? = nil) async throws(Ory.Failure) -> Ory.SuccessfulNativeLogin {
        try await self.contract.selfService.fedCm.token.update(
            OryContracts2.SelfService.FedCm.Token.Request.Update(csrfToken: csrfToken, token: token, nonce: nonce, transientPayload: transientPayload)
        )
    }
}
