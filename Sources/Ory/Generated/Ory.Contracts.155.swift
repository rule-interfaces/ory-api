public import JSON
public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.V2alpha1.Admin.IssuedApiKeys {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let keyId: String
    }
}

extension Ory.Path.V2alpha1.Admin.IssuedApiKeys {
    public func callAsFunction(_ keyId: String) -> Ory.Path.V2alpha1.Admin.IssuedApiKeys.Item { .init(contract: contract, keyId: keyId) }
}

extension Ory.Path.V2alpha1.Admin.IssuedApiKeys.Item {
    public func get() async throws(Ory.Failure) -> Ory.IssuedApiKey { try await self.contract.v2alpha1.admin.issuedApiKeys.get(keyId: self.keyId) }

    public func update(
        _ query: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.UpdateQuery,
        _ request: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update
    ) async throws(Ory.Failure) -> Ory.IssuedApiKey {
        try await self.contract.v2alpha1.admin.issuedApiKeys.update(keyId: self.keyId, query, request)
    }

    public func revoke(description: String? = nil, reason: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Revoke.Reason? = nil) async throws(Ory.Failure) {
        try await self.contract.v2alpha1.admin.issuedApiKeys.revoke(keyId: self.keyId, OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Revoke(description: description, reason: reason))
    }

    public func rotate(
        ipRestriction: Ory.IPRestriction? = nil,
        metadata: JSON? = nil,
        name: String? = nil,
        rateLimitPolicy: Ory.RateLimitPolicy? = nil,
        scopes: [String]? = nil,
        visibility: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Rotate.Visibility? = nil
    ) async throws(Ory.Failure) -> Ory.RotateIssuedApiKeyResponse {
        try await self.contract.v2alpha1.admin.issuedApiKeys.rotate(
            keyId: self.keyId,
            OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Rotate(
                ipRestriction: ipRestriction,
                metadata: metadata,
                name: name,
                rateLimitPolicy: rateLimitPolicy,
                scopes: scopes,
                visibility: visibility
            )
        )
    }
}
