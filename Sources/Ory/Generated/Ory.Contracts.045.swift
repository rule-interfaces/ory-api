import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2 {
    public struct Tokens: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2 {
    public var tokens: Ory.Path.Admin.Oauth2.Tokens { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Tokens {
    public func delete(clientId: String) async throws(Ory.Failure) { try await self.contract.admin.oauth2.tokens.delete(OryContracts1.Admin.Oauth2.Tokens.Request.DeleteQuery(clientId: clientId)) }
}
