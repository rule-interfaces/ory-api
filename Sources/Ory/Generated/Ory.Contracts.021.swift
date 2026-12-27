public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Identities.By {
    public struct ExternalId: Sendable {
        package let contract: OryContracts.API
        package let externalId: String
    }
}

extension Ory.Path.Admin.Identities.By {
    public func externalId(_ externalId: String) -> Ory.Path.Admin.Identities.By.ExternalId { .init(contract: contract, externalId: externalId) }
}

extension Ory.Path.Admin.Identities.By.ExternalId {
    public func get(includeCredential: [OryContracts1.Admin.Identities.By.External.Request.GetQuery.IncludeCredential]? = nil) async throws(Ory.Failure) -> Ory.Identity {
        try await self.contract.admin.identities.by.external.get(externalId: self.externalId, OryContracts1.Admin.Identities.By.External.Request.GetQuery(includeCredential: includeCredential))
    }
}
