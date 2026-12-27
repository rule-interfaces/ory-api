import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects.ItemStep {
    public struct Members: Sendable {
        package let contract: OryContracts.API
        package let project: String
    }
}

extension Ory.Path.Projects.ItemStep {
    public var members: Ory.Path.Projects.ItemStep.Members { .init(contract: contract, project: project) }
}

extension Ory.Path.Projects.ItemStep.Members {
    public func list() async throws(Ory.Failure) -> [Ory.ProjectMember] { try await self.contract.projects.members.list(project: self.project) }
}
