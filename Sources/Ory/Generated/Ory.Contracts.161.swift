import Ory_Contracts_3
public import Ory_Types

extension Ory.Path.Workspace {
    public struct Projects: Sendable {
        package let contract: OryContracts.API
        package let workspace: String
    }
}

extension Ory.Path.Workspace {
    public var projects: Ory.Path.Workspace.Projects { .init(contract: contract, workspace: workspace) }
}

extension Ory.Path.Workspace.Projects {
    public func list() async throws(Ory.Failure) -> Ory.ListWorkspaceProjects { try await self.contract.workspaces.projects.list(workspace: self.workspace) }
}
