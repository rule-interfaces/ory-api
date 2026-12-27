public import JSON
public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.V2alpha1.Admin {
    public struct ImportedApiKeys: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.V2alpha1.Admin {
    public var importedApiKeys: Ory.Path.V2alpha1.Admin.ImportedApiKeys { .init(contract: contract) }
}

extension Ory.Path.V2alpha1.Admin.ImportedApiKeys {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, filter: String? = nil) async throws(Ory.Failure) -> Ory.ListImportedApiKeysResponse {
        try await self.contract.v2alpha1.admin.importedApiKeys.list(OryContracts2.V2alpha1.Admin.ImportedApiKeys.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, filter: filter))
    }

    public func create(
        actorId: String? = nil,
        ipRestriction: Ory.IPRestriction? = nil,
        metadata: JSON? = nil,
        name: String? = nil,
        rateLimitPolicy: Ory.RateLimitPolicy? = nil,
        rawKey: String? = nil,
        requestId: String? = nil,
        scopes: [String]? = nil,
        ttl: String? = nil,
        visibility: OryContracts2.V2alpha1.Admin.ImportedApiKeys.Request.Create.Visibility? = nil
    ) async throws(Ory.Failure) -> Ory.ImportedApiKey {
        try await self.contract.v2alpha1.admin.importedApiKeys.create(
            OryContracts2.V2alpha1.Admin.ImportedApiKeys.Request.Create(
                actorId: actorId,
                ipRestriction: ipRestriction,
                metadata: metadata,
                name: name,
                rateLimitPolicy: rateLimitPolicy,
                rawKey: rawKey,
                requestId: requestId,
                scopes: scopes,
                ttl: ttl,
                visibility: visibility
            )
        )
    }

    public func batchCreate(requests: [Ory.ImportApiKeyRequest]? = nil) async throws(Ory.Failure) -> Ory.BatchCreateImportedApiKeysResponse {
        try await self.contract.v2alpha1.admin.importedApiKeys.batchCreate(OryContracts2.V2alpha1.Admin.ImportedApiKeys.Request.BatchCreate(requests: requests))
    }
}
