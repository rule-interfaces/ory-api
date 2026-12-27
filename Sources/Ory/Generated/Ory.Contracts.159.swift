import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.ProjectsStep {
    public struct Token: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
        package let tokenId: String
    }
}

extension Ory.Path.ProjectsStep {
    public func token(_ tokenId: String) -> Ory.Path.ProjectsStep.Token { .init(contract: contract, projectId: projectId, tokenId: tokenId) }
}

extension Ory.Path.ProjectsStep.Token {
    public func delete() async throws(Ory.Failure) { try await self.contract.projects.tokens.delete(projectId: self.projectId, tokenId: self.tokenId) }
}
