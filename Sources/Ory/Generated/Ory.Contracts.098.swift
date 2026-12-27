public import Ory_Contracts_2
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
    public func create(
        _ query: OryContracts2.RelationTuples.Batch.Check.Request.CreateQuery,
        _ request: OryContracts2.RelationTuples.Batch.Check.Request.Create
    ) async throws(Ory.Failure) -> Ory.BatchCheckPermissionResult {
        try await self.contract.relationTuples.batch.check.create(query, request)
    }
}
