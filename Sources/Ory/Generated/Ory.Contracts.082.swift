import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.RelationTuples.Batch {
    public struct Check: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.RelationTuples.Batch {
    public var check: Ory.Path.RelationTuples.Batch.Check { .init(contract: contract) }
}

extension Ory.Path.RelationTuples.Batch.Check {
    public func create(maxDepth: Int64? = nil, tuples: [Ory.Relationship]? = nil) async throws(Ory.Failure) -> Ory.BatchCheckPermissionResult {
        try await self.contract.relationTuples.batch.check.create(
            OryContracts2.RelationTuples.Batch.Check.Request.CreateQuery(maxDepth: maxDepth),
            OryContracts2.RelationTuples.Batch.Check.Request.Create(tuples: tuples)
        )
    }
}
