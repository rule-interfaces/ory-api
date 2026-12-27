import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects.ItemStep {
    public struct Token: Sendable {
        package let contract: OryContracts.API
        package let project: String
        package let tokenId: String
    }
}

extension Ory.Path.Projects.ItemStep {
    public func token(_ tokenId: String) -> Ory.Path.Projects.ItemStep.Token { .init(contract: contract, project: project, tokenId: tokenId) }
}

extension Ory.Path.Projects.ItemStep.Token {
    public func delete() async throws(Ory.Failure) { try await self.contract.projects.tokens.delete(project: self.project, tokenId: self.tokenId) }
}
