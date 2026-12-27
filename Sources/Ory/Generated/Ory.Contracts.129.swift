import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Sessions {
    public struct TokenExchange: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Sessions {
    public var tokenExchange: Ory.Path.Sessions.TokenExchange { .init(contract: contract) }
}

extension Ory.Path.Sessions.TokenExchange {
    public func get(initCode: String, returnToCode: String) async throws(Ory.Failure) -> Ory.SuccessfulNativeLogin {
        try await self.contract.sessions.tokenExchange.get(OryContracts2.Sessions.TokenExchange.Request.GetQuery(initCode: initCode, returnToCode: returnToCode))
    }
}
