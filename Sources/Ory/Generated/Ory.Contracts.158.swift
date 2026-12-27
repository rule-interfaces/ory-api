import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.ProjectsStep {
    public struct Member: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
        package let member: String
    }
}

extension Ory.Path.ProjectsStep {
    public func member(_ member: String) -> Ory.Path.ProjectsStep.Member { .init(contract: contract, projectId: projectId, member: member) }
}

extension Ory.Path.ProjectsStep.Member {
    public func delete() async throws(Ory.Failure) { try await self.contract.projects.members.delete(projectId: self.projectId, member: self.member) }
}
