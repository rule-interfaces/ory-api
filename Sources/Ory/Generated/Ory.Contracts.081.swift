public import Ory_Types

extension Ory.Path.RelationTuples {
    public struct Batch: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.RelationTuples {
    public var batch: Ory.Path.RelationTuples.Batch { .init(contract: contract) }
}
