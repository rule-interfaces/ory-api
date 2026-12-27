public import Ory_Types

extension Ory.Path.Projects {
    public struct ItemStep: Sendable {
        package let contract: OryContracts.API
        package let project: String
    }
}

extension Ory.Path.Projects {
    public func callAsFunction(_ project: String) -> Ory.Path.Projects.ItemStep { .init(contract: contract, project: project) }
}
