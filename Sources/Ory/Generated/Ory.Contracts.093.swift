public import Coder
public import IETF_RFC_3339
import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects.ItemStep {
    public struct Tokens: Sendable {
        package let contract: OryContracts.API
        package let project: String
    }
}

extension Ory.Path.Projects.ItemStep {
    public var tokens: Ory.Path.Projects.ItemStep.Tokens { .init(contract: contract, project: project) }
}

extension Ory.Path.Projects.ItemStep.Tokens {
    public func list() async throws(Ory.Failure) -> [Ory.ProjectApiKey] { try await self.contract.projects.tokens.list(project: self.project) }

    public func create(name: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Ory.Failure) -> Ory.ProjectApiKey {
        try await self.contract.projects.tokens.create(project: self.project, OryContracts2.Projects.Tokens.Request.Create(name: name, expiresAt: expiresAt))
    }
}
