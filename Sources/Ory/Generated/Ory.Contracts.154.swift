public import JSON
public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.V2alpha1.Admin {
    public struct IssuedApiKeys: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.V2alpha1.Admin {
    public var issuedApiKeys: Ory.Path.V2alpha1.Admin.IssuedApiKeys { .init(contract: contract) }
}

extension Ory.Path.V2alpha1.Admin.IssuedApiKeys {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, filter: String? = nil) async throws(Ory.Failure) -> Ory.ListIssuedApiKeysResponse {
        try await self.contract.v2alpha1.admin.issuedApiKeys.list(OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, filter: filter))
    }

    public func create(
        actorId: String? = nil,
        ipRestriction: Ory.IPRestriction? = nil,
        metadata: JSON? = nil,
        name: String? = nil,
        rateLimitPolicy: Ory.RateLimitPolicy? = nil,
        requestId: String? = nil,
        scopes: [String]? = nil,
        ttl: String? = nil,
        visibility: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Create.Visibility? = nil
    ) async throws(Ory.Failure) -> Ory.IssueApiKeyResponse {
        try await self.contract.v2alpha1.admin.issuedApiKeys.create(
            OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Create(
                actorId: actorId,
                ipRestriction: ipRestriction,
                metadata: metadata,
                name: name,
                rateLimitPolicy: rateLimitPolicy,
                requestId: requestId,
                scopes: scopes,
                ttl: ttl,
                visibility: visibility
            )
        )
    }
}
