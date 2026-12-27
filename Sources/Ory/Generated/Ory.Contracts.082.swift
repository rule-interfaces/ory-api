public import Ory_Types

extension Ory.Path.Projects.Item {
    public struct Opl: Sendable {
        package let contract: OryContracts.API
        package let projectId: String
    }
}

extension Ory.Path.Projects.Item {
    public var opl: Ory.Path.Projects.Item.Opl { .init(contract: contract, projectId: projectId) }
}
