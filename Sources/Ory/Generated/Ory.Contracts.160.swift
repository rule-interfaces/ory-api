public import Ory_Contracts_3
public import Ory_Types

extension Ory.Path {
    public struct Workspace: Sendable {
        package let contract: OryContracts.API
        package let workspace: String
    }
}

extension Ory.Path {
    public func workspace(_ workspace: String) -> Ory.Path.Workspace { .init(contract: contract, workspace: workspace) }
}

extension Ory.Path.Workspace {
    public func get() async throws(Ory.Failure) -> Ory.Workspace { try await self.contract.workspaces.get(workspace: self.workspace) }

    public func replace(name: String, accessPolicy: OryContracts3.Workspaces.Request.Replace.AccessPolicy? = nil) async throws(Ory.Failure) -> Ory.Workspace {
        try await self.contract.workspaces.replace(workspace: self.workspace, OryContracts3.Workspaces.Request.Replace(name: name, accessPolicy: accessPolicy))
    }
}
