import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Oauth2 {
    public struct Revoke: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Oauth2 {
    public var revoke: Ory.Path.Oauth2.Revoke { .init(contract: contract) }
}

extension Ory.Path.Oauth2.Revoke {
    public func create(
        token: String,
        clientAssertion: String? = nil,
        clientAssertionType: String? = nil,
        clientId: String? = nil,
        clientSecret: String? = nil,
        tokenTypeHint: String? = nil
    ) async throws(Ory.Failure) {
        try await self.contract.oauth2.revoke.create(
            OryContracts1.Oauth2.Revoke.Request.Create(
                token: token,
                clientAssertion: clientAssertion,
                clientAssertionType: clientAssertionType,
                clientId: clientId,
                clientSecret: clientSecret,
                tokenTypeHint: tokenTypeHint
            )
        )
    }
}
