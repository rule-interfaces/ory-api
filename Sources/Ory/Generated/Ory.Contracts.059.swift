public import JSON
import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin {
    public struct KeysStep: Sendable {
        package let contract: OryContracts.API
        package let set: String
    }
}

extension Ory.Path.Admin {
    public func keys(_ set: String) -> Ory.Path.Admin.KeysStep { .init(contract: contract, set: set) }
}

extension Ory.Path.Admin.KeysStep {
    public func get() async throws(Ory.Failure) -> Ory.JsonWebKeySet { try await self.contract.admin.keys.get(set: self.set) }

    public func create(alg: String, kid: String, use: String) async throws(Ory.Failure) -> Ory.JsonWebKeySet {
        try await self.contract.admin.keys.create(set: self.set, OryContracts1.Admin.Keys.Request.Create(alg: alg, kid: kid, use: use))
    }

    public func replace(keys: [Ory.JsonWebKey]? = nil, additional: [String: JSON] = [:]) async throws(Ory.Failure) -> Ory.JsonWebKeySet {
        try await self.contract.admin.keys.replace(set: self.set, OryContracts1.Admin.Keys.Request.ReplaceSetRequest(keys: keys, additional: additional))
    }

    public func delete() async throws(Ory.Failure) { try await self.contract.admin.keys.delete(set: self.set) }
}
