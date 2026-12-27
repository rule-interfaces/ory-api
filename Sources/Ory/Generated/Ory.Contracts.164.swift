import Ory_Contracts_3
public import Ory_Types

extension Ory.Path.Workspace {
    public struct Token: Sendable {
        package let contract: OryContracts.API
        package let workspace: String
        package let tokenId: String
    }
}

extension Ory.Path.Workspace {
    public func token(_ tokenId: String) -> Ory.Path.Workspace.Token { .init(contract: contract, workspace: workspace, tokenId: tokenId) }
}

extension Ory.Path.Workspace.Token {
    public func delete() async throws(Ory.Failure) { try await self.contract.workspaces.tokens.delete(workspace: self.workspace, tokenId: self.tokenId) }
}
