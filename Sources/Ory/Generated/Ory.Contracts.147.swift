public import Ory_Types

extension Ory.Path.ProjectsStep {
    public struct Opl: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
    }
}

extension Ory.Path.ProjectsStep {
    public var opl: Ory.Path.ProjectsStep.Opl { .init(contract: contract, projectId: projectId) }
}
