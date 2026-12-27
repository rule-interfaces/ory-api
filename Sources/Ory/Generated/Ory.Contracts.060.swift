public import JSON
import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin {
    public struct Key: Sendable {
        package let contract: OryContracts.API
        package let set: String
        package let kid: String
    }
}

extension Ory.Path.Admin {
    public func key(_ set: String, _ kid: String) -> Ory.Path.Admin.Key { .init(contract: contract, set: set, kid: kid) }
}

extension Ory.Path.Admin.Key {
    public func get() async throws(Ory.Failure) -> Ory.JsonWebKeySet { try await self.contract.admin.keys.get(set: self.set, kid: self.kid) }

    public func replace(kty: String, alg: String? = nil, kid: String? = nil, use: String? = nil, additional: [String: JSON] = [:]) async throws(Ory.Failure) -> Ory.JsonWebKey {
        try await self.contract.admin.keys.replace(set: self.set, kid: self.kid, OryContracts1.Admin.Keys.Request.ReplaceSetKid(kty: kty, alg: alg, kid: kid, use: use, additional: additional))
    }

    public func delete() async throws(Ory.Failure) { try await self.contract.admin.keys.delete(set: self.set, kid: self.kid) }
}
