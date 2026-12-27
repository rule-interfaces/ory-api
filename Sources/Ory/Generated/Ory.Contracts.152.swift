public import Coder
public import IETF_RFC_3339
import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.ProjectsStep {
    public struct Tokens: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
    }
}

extension Ory.Path.ProjectsStep {
    public var tokens: Ory.Path.ProjectsStep.Tokens { .init(contract: contract, projectId: projectId) }
}

extension Ory.Path.ProjectsStep.Tokens {
    public func list() async throws(Ory.Failure) -> [Ory.ProjectApiKey] { try await self.contract.projects.tokens.list(projectId: self.projectId) }

    public func create(name: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Ory.Failure) -> Ory.ProjectApiKey {
        try await self.contract.projects.tokens.create(projectId: self.projectId, OryContracts2.Projects.Tokens.Request.Create(name: name, expiresAt: expiresAt))
    }
}
