public import Coder
public import IETF_RFC_9562
public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path {
    public struct Projects: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var projects: Ory.Path.Projects { .init(contract: contract) }
}

extension Ory.Path.Projects {
    public func list() async throws(Ory.Failure) -> [Ory.ProjectMetadata] { try await self.contract.projects.list() }

    public func create(
        environment: OryContracts2.Projects.Request.Create.Environment,
        name: String,
        homeRegion: OryContracts2.Projects.Request.Create.HomeRegion? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Ory.Failure) -> Ory.Project {
        try await self.contract.projects.create(OryContracts2.Projects.Request.Create(environment: environment, name: name, homeRegion: homeRegion, workspaceId: workspaceId))
    }
}
