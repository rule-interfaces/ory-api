public import Coder
public import IETF_RFC_3339
import Ory_Contracts_3
public import Ory_Types

extension Ory.Path.Workspace {
    public struct Tokens: Sendable {
        package let contract: OryContracts.API
        package let workspace: String
    }
}

extension Ory.Path.Workspace {
    public var tokens: Ory.Path.Workspace.Tokens { .init(contract: contract, workspace: workspace) }
}

extension Ory.Path.Workspace.Tokens {
    public func list() async throws(Ory.Failure) -> [Ory.WorkspaceApiKey] { try await self.contract.workspaces.tokens.list(workspace: self.workspace) }

    public func create(name: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Ory.Failure) -> Ory.WorkspaceApiKey {
        try await self.contract.workspaces.tokens.create(workspace: self.workspace, OryContracts3.Workspaces.Tokens.Request.Create(name: name, expiresAt: expiresAt))
    }
}
