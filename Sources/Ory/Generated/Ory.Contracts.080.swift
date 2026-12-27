import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects {
    public struct Item: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
    }
}

extension Ory.Path.Projects {
    public func callAsFunction(_ projectId: String) -> Ory.Path.Projects.Item { .init(contract: contract, projectId: projectId) }
}

extension Ory.Path.Projects.Item {
    public func get() async throws(Ory.Failure) -> Ory.Project { try await self.contract.projects.get(projectId: self.projectId) }

    public func replace(
        corsAdmin: Ory.ProjectCors,
        corsPublic: Ory.ProjectCors,
        name: String,
        organizations: [Ory.BasicOrganization],
        services: Ory.ProjectServices
    ) async throws(Ory.Failure) -> Ory.SuccessfulProjectUpdate {
        try await self.contract.projects.replace(
            projectId: self.projectId,
            OryContracts2.Projects.Request.Replace(corsAdmin: corsAdmin, corsPublic: corsPublic, name: name, organizations: organizations, services: services)
        )
    }

    public func update(_ request: [Ory.JsonPatch]) async throws(Ory.Failure) -> Ory.SuccessfulProjectUpdate { try await self.contract.projects.update(projectId: self.projectId, request) }

    public func delete() async throws(Ory.Failure) { try await self.contract.projects.delete(projectId: self.projectId) }
}
