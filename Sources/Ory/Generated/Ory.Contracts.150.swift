public import Ory_Types

extension Ory.Path.ProjectsStep {
    public struct Revision: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
    }
}

extension Ory.Path.ProjectsStep {
    public var revision: Ory.Path.ProjectsStep.Revision { .init(contract: contract, projectId: projectId) }
}
