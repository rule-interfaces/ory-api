import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.ProjectsStep {
    public struct Members: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
    }
}

extension Ory.Path.ProjectsStep {
    public var members: Ory.Path.ProjectsStep.Members { .init(contract: contract, projectId: projectId) }
}

extension Ory.Path.ProjectsStep.Members {
    public func list() async throws(Ory.Failure) -> [Ory.ProjectMember] { try await self.contract.projects.members.list(projectId: self.projectId) }
}
