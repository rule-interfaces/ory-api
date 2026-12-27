import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects.ItemStep {
    public struct Member: Sendable {
        package let contract: OryContracts.API
        package let project: String
        package let member: String
    }
}

extension Ory.Path.Projects.ItemStep {
    public func member(_ member: String) -> Ory.Path.Projects.ItemStep.Member { .init(contract: contract, project: project, member: member) }
}

extension Ory.Path.Projects.ItemStep.Member {
    public func delete() async throws(Ory.Failure) { try await self.contract.projects.members.delete(project: self.project, member: self.member) }
}
