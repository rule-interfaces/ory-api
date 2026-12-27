public import JSON
public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.V2alpha1 {
    public struct ApiKeys: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.V2alpha1 {
    public var apiKeys: Ory.Path.V2alpha1.ApiKeys { .init(contract: contract) }
}

extension Ory.Path.V2alpha1.ApiKeys {
    public func selfRevoke(credential: String? = nil, reason: OryContracts2.V2alpha1.ApiKeys.Request.SelfRevoke.Reason? = nil) async throws(Ory.Failure) -> JSON {
        try await self.contract.v2alpha1.apiKeys.selfRevoke(OryContracts2.V2alpha1.ApiKeys.Request.SelfRevoke(credential: credential, reason: reason))
    }
}
