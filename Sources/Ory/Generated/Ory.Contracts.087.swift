public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects.Item {
    public struct Organization: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
        package let organizationId: String
    }
}

extension Ory.Path.Projects.Item {
    public func organization(_ organizationId: String) -> Ory.Path.Projects.Item.Organization { .init(contract: contract, projectId: projectId, organizationId: organizationId) }
}

extension Ory.Path.Projects.Item.Organization {
    public func get() async throws(Ory.Failure) -> Ory.GetOrganizationResponse { try await self.contract.projects.organizations.get(projectId: self.projectId, organizationId: self.organizationId) }

    public func replace(
        defaultRegion: OryContracts2.Projects.Organizations.Request.Replace.DefaultRegion? = nil,
        domains: [String]? = nil,
        label: String? = nil,
        sessionLifespan: String? = nil
    ) async throws(Ory.Failure) -> Ory.Organization {
        try await self.contract.projects.organizations.replace(
            projectId: self.projectId,
            organizationId: self.organizationId,
            OryContracts2.Projects.Organizations.Request.Replace(defaultRegion: defaultRegion, domains: domains, label: label, sessionLifespan: sessionLifespan)
        )
    }

    public func delete() async throws(Ory.Failure) { try await self.contract.projects.organizations.delete(projectId: self.projectId, organizationId: self.organizationId) }
}
