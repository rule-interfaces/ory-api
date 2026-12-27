public import JSON
public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.V2alpha1.Admin {
    public struct ApiKeys: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.V2alpha1.Admin {
    public var apiKeys: Ory.Path.V2alpha1.Admin.ApiKeys { .init(contract: contract) }
}

extension Ory.Path.V2alpha1.Admin.ApiKeys {
    public func batchVerify(
        _ headers: OryContracts2.V2alpha1.Admin.ApiKeys.Request.BatchVerifyHeaders,
        _ request: OryContracts2.V2alpha1.Admin.ApiKeys.Request.BatchVerify
    ) async throws(Ory.Failure) -> Ory.BatchVerifyApiKeysResponse {
        try await self.contract.v2alpha1.admin.apiKeys.batchVerify(headers, request)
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

    public func verify(
        _ headers: OryContracts2.V2alpha1.Admin.ApiKeys.Request.VerifyHeaders,
        _ request: OryContracts2.V2alpha1.Admin.ApiKeys.Request.Verify
    ) async throws(Ory.Failure) -> Ory.VerifyApiKeyResponse {
        try await self.contract.v2alpha1.admin.apiKeys.verify(headers, request)
    }
}
