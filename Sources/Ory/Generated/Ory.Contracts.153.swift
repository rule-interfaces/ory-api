public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.V2alpha1.Admin.ImportedApiKeys {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let keyId: String
    }
}

extension Ory.Path.V2alpha1.Admin.ImportedApiKeys {
    public func callAsFunction(_ keyId: String) -> Ory.Path.V2alpha1.Admin.ImportedApiKeys.Item { .init(contract: contract, keyId: keyId) }
}

extension Ory.Path.V2alpha1.Admin.ImportedApiKeys.Item {
    public func get() async throws(Ory.Failure) -> Ory.ImportedApiKey { try await self.contract.v2alpha1.admin.importedApiKeys.get(keyId: self.keyId) }

    public func update(
        _ query: OryContracts2.V2alpha1.Admin.ImportedApiKeys.Request.UpdateQuery,
        _ request: OryContracts2.V2alpha1.Admin.ImportedApiKeys.Request.Update
    ) async throws(Ory.Failure) -> Ory.ImportedApiKey {
        try await self.contract.v2alpha1.admin.importedApiKeys.update(keyId: self.keyId, query, request)
    }

    public func delete() async throws(Ory.Failure) { try await self.contract.v2alpha1.admin.importedApiKeys.delete(keyId: self.keyId) }

    public func revoke(description: String? = nil, reason: OryContracts2.V2alpha1.Admin.ImportedApiKeys.Request.Revoke.Reason? = nil) async throws(Ory.Failure) {
        try await self.contract.v2alpha1.admin.importedApiKeys.revoke(keyId: self.keyId, OryContracts2.V2alpha1.Admin.ImportedApiKeys.Request.Revoke(description: description, reason: reason))
    }
}
