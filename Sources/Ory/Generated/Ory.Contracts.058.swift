import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Trust.Grants.JwtBearer.Issuers {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Admin.Trust.Grants.JwtBearer.Issuers {
    public func callAsFunction(_ id: String) -> Ory.Path.Admin.Trust.Grants.JwtBearer.Issuers.Item { .init(contract: contract, id: id) }
}

extension Ory.Path.Admin.Trust.Grants.JwtBearer.Issuers.Item {
    public func get() async throws(Ory.Failure) -> Ory.TrustedOAuth2JwtGrantIssuer { try await self.contract.admin.trust.grants.jwtBearer.issuers.get(id: self.id) }

    public func delete() async throws(Ory.Failure) { try await self.contract.admin.trust.grants.jwtBearer.issuers.delete(id: self.id) }
}
