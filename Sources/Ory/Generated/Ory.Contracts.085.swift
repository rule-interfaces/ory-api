public import Ory_Types

extension Ory.Path.Projects.Item {
    public struct Revision: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
    }
}

extension Ory.Path.Projects.Item {
    public var revision: Ory.Path.Projects.Item.Revision { .init(contract: contract, projectId: projectId) }
}
