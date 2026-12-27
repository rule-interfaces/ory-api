import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.Projects.Item.Opl {
    public struct Validate: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
    }
}

extension Ory.Path.Projects.Item.Opl {
    public var validate: Ory.Path.Projects.Item.Opl.Validate { .init(contract: contract, projectId: projectId) }
}

extension Ory.Path.Projects.Item.Opl.Validate {
    public func create(_ request: String) async throws(Ory.Failure) -> Ory.OplValidateResult { try await self.contract.projects.opl.validate.create(projectId: self.projectId, request) }
}
