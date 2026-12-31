public import JSON
public import Ory_Contracts_2

extension Ory.Path.V2alpha1.Admin {
    public struct ApiKeys: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.V2alpha1.Admin {
    public var apiKeys: Ory.Path.V2alpha1.Admin.ApiKeys { .init(contract: contract) }
}

extension Ory.Path.V2alpha1.Admin.ApiKeys {
    public func batchVerify(requests: [Ory.VerifyApiKeyRequest]? = nil, cacheControl: String? = nil, pragma: String? = nil) async throws(Ory.Failure) -> Ory.BatchVerifyApiKeysResponse {
        try await self.contract.v2alpha1.admin.apiKeys.batchVerify(
            OryContracts2.V2alpha1.Admin.ApiKeys.Request.BatchVerifyHeaders(cacheControl: cacheControl, pragma: pragma),
            OryContracts2.V2alpha1.Admin.ApiKeys.Request.BatchVerify(requests: requests)
        )
    }

    public func derive(
        algorithm: OryContracts2.V2alpha1.Admin.ApiKeys.Request.Derive.Algorithm? = nil,
        audiences: [String]? = nil,
        credential: String? = nil,
        customClaims: JSON? = nil,
        scopes: [String]? = nil,
        ttl: String? = nil
    ) async throws(Ory.Failure) -> Ory.DeriveTokenResponse {
        try await self.contract.v2alpha1.admin.apiKeys.derive(
            OryContracts2.V2alpha1.Admin.ApiKeys.Request.Derive(algorithm: algorithm, audiences: audiences, credential: credential, customClaims: customClaims, scopes: scopes, ttl: ttl)
        )
    }

    public func verify(credential: String? = nil, expectedAudiences: [String]? = nil, cacheControl: String? = nil, pragma: String? = nil) async throws(Ory.Failure) -> Ory.VerifyApiKeyResponse {
        try await self.contract.v2alpha1.admin.apiKeys.verify(
            OryContracts2.V2alpha1.Admin.ApiKeys.Request.VerifyHeaders(cacheControl: cacheControl, pragma: pragma),
            OryContracts2.V2alpha1.Admin.ApiKeys.Request.Verify(credential: credential, expectedAudiences: expectedAudiences)
        )
    }
}
