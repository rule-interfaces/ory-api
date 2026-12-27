public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects.Item {
    public struct Organizations: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
    }
}

extension Ory.Path.Projects.Item {
    public var organizations: Ory.Path.Projects.Item.Organizations { .init(contract: contract, projectId: projectId) }
}

extension Ory.Path.Projects.Item.Organizations {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil, domain: String? = nil) async throws(Ory.Failure) -> Ory.ListOrganizationsResponse {
        try await self.contract.projects.organizations.list(projectId: self.projectId, OryContracts2.Projects.Organizations.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, domain: domain))
    }

    public func create(
        defaultRegion: OryContracts2.Projects.Organizations.Request.Create.DefaultRegion? = nil,
        domains: [String]? = nil,
        label: String? = nil,
        sessionLifespan: String? = nil
    ) async throws(Ory.Failure) -> Ory.Organization {
        try await self.contract.projects.organizations.create(
            projectId: self.projectId,
            OryContracts2.Projects.Organizations.Request.Create(defaultRegion: defaultRegion, domains: domains, label: label, sessionLifespan: sessionLifespan)
        )
    }
}
