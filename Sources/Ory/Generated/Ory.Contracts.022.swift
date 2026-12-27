public import JSON
public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Identities {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let id: String
    }
}

extension Ory.Path.Admin.Identities {
    public func callAsFunction(_ id: String) -> Ory.Path.Admin.Identities.Item { .init(contract: contract, id: id) }
}

extension Ory.Path.Admin.Identities.Item {
    public func get(includeCredential: [OryContracts1.Admin.Identities.Request.GetQuery.IncludeCredential]? = nil) async throws(Ory.Failure) -> Ory.Identity {
        try await self.contract.admin.identities.get(id: self.id, OryContracts1.Admin.Identities.Request.GetQuery(includeCredential: includeCredential))
    }

    public func replace(
        schemaId: String,
        state: OryContracts1.Admin.Identities.Request.Replace.State,
        traits: JSON,
        credentials: Ory.IdentityWithCredentials? = nil,
        externalId: String? = nil,
        metadataAdmin: JSON? = nil,
        metadataPublic: JSON? = nil,
        region: OryContracts1.Admin.Identities.Request.Replace.Region? = nil
    ) async throws(Ory.Failure) -> Ory.Identity {
        try await self.contract.admin.identities.replace(
            id: self.id,
            OryContracts1.Admin.Identities.Request.Replace(
                schemaId: schemaId,
                state: state,
                traits: traits,
                credentials: credentials,
                externalId: externalId,
                metadataAdmin: metadataAdmin,
                metadataPublic: metadataPublic,
                region: region
            )
        )
    }

    public func update(_ request: [Ory.JsonPatch]) async throws(Ory.Failure) -> Ory.Identity { try await self.contract.admin.identities.update(id: self.id, request) }

    public func delete() async throws(Ory.Failure) { try await self.contract.admin.identities.delete(id: self.id) }
}
