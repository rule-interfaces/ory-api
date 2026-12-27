import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects.Item {
    public struct RevisionStep: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
        package let revisionId: String
    }
}

extension Ory.Path.Projects.Item {
    public func revision(_ revisionId: String) -> Ory.Path.Projects.Item.RevisionStep { .init(contract: contract, projectId: projectId, revisionId: revisionId) }
}

extension Ory.Path.Projects.Item.RevisionStep {
    public func update(_ request: [Ory.JsonPatch]) async throws(Ory.Failure) -> Ory.SuccessfulProjectUpdate {
        try await self.contract.projects.revision.update(projectId: self.projectId, revisionId: self.revisionId, request)
    }
}
