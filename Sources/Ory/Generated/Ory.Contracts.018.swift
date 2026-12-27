public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin {
    public struct Identities: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin {
    public var identities: Ory.Path.Admin.Identities { .init(contract: contract) }
}

extension Ory.Path.Admin.Identities {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        consistency: Ory.Change<OryContracts1.Admin.Identities.Request.ListQuery.Consistency>? = nil,
        ids: [String]? = nil,
        externalIds: [String]? = nil,
        credentialsIdentifier: String? = nil,
        previewCredentialsIdentifierSimilar: String? = nil,
        includeCredential: [String]? = nil,
        organizationId: String? = nil
    ) async throws(Ory.Failure) -> [Ory.Identity] {
        try await self.contract.admin.identities.list(
            OryContracts1.Admin.Identities.Request.ListQuery(
                perPage: perPage,
                page: page,
                pageSize: pageSize,
                pageToken: pageToken,
                consistency: consistency,
                ids: ids,
                externalIds: externalIds,
                credentialsIdentifier: credentialsIdentifier,
                previewCredentialsIdentifierSimilar: previewCredentialsIdentifierSimilar,
                includeCredential: includeCredential,
                organizationId: organizationId
            )
        ).body
    }

    public func create(
        schemaId: String,
        traits: JSON,
        credentials: Ory.IdentityWithCredentials? = nil,
        externalId: String? = nil,
        metadataAdmin: JSON? = nil,
        metadataPublic: JSON? = nil,
        organizationId: String? = nil,
        recoveryAddresses: [Ory.RecoveryIdentityAddress]? = nil,
        region: OryContracts1.Admin.Identities.Request.Create.Region? = nil,
        state: OryContracts1.Admin.Identities.Request.Create.State? = nil,
        verifiableAddresses: [Ory.VerifiableIdentityAddress]? = nil
    ) async throws(Ory.Failure) -> Ory.Identity {
        try await self.contract.admin.identities.create(
            OryContracts1.Admin.Identities.Request.Create(
                schemaId: schemaId,
                traits: traits,
                credentials: credentials,
                externalId: externalId,
                metadataAdmin: metadataAdmin,
                metadataPublic: metadataPublic,
                organizationId: organizationId,
                recoveryAddresses: recoveryAddresses,
                region: region,
                state: state,
                verifiableAddresses: verifiableAddresses
            )
        )
    }

    public func update(identities: [Ory.IdentityPatch]? = nil, withPartialInserts: Bool? = nil) async throws(Ory.Failure) -> Ory.BatchPatchIdentitiesResponse {
        try await self.contract.admin.identities.update(OryContracts1.Admin.Identities.Request.UpdateRequest(identities: identities, withPartialInserts: withPartialInserts))
    }

    public func listReply(
        perPage: Int64? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        consistency: Ory.Change<OryContracts1.Admin.Identities.Request.ListQuery.Consistency>? = nil,
        ids: [String]? = nil,
        externalIds: [String]? = nil,
        credentialsIdentifier: String? = nil,
        previewCredentialsIdentifierSimilar: String? = nil,
        includeCredential: [String]? = nil,
        organizationId: String? = nil
    ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Admin.Identities.Reply.ListHeaders, [Ory.Identity]> {
        try await self.contract.admin.identities.list(
            OryContracts1.Admin.Identities.Request.ListQuery(
                perPage: perPage,
                page: page,
                pageSize: pageSize,
                pageToken: pageToken,
                consistency: consistency,
                ids: ids,
                externalIds: externalIds,
                credentialsIdentifier: credentialsIdentifier,
                previewCredentialsIdentifierSimilar: previewCredentialsIdentifierSimilar,
                includeCredential: includeCredential,
                organizationId: organizationId
            )
        )
    }
}
