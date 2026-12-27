import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Oauth2 {
    public struct Introspect: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Oauth2 {
    public var introspect: Ory.Path.Admin.Oauth2.Introspect { .init(contract: contract) }
}

extension Ory.Path.Admin.Oauth2.Introspect {
    public func create(token: String, scope: String? = nil, tokenTypeHint: String? = nil) async throws(Ory.Failure) -> Ory.IntrospectedOAuth2Token {
        try await self.contract.admin.oauth2.introspect.create(OryContracts1.Admin.Oauth2.Introspect.Request.Create(token: token, scope: scope, tokenTypeHint: tokenTypeHint))
    }
}
