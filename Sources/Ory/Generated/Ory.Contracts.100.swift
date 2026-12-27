public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.RelationTuples.Check {
    public struct Openapi: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.RelationTuples.Check {
    public var openapi: Ory.Path.RelationTuples.Check.Openapi { .init(contract: contract) }
}

extension Ory.Path.RelationTuples.Check.Openapi {
    public func get(
        namespace: String? = nil,
        object: String? = nil,
        relation: String? = nil,
        subjectId: String? = nil,
        subjectSetNamespace: String? = nil,
        subjectSetObject: String? = nil,
        subjectSetRelation: String? = nil,
        maxDepth: Int64? = nil
    ) async throws(Ory.Failure) -> Ory.CheckPermissionResult {
        try await self.contract.relationTuples.check.openapi.get(
            OryContracts2.RelationTuples.Check.Openapi.Request.GetQuery(
                namespace: namespace,
                object: object,
                relation: relation,
                subjectId: subjectId,
                subjectSetNamespace: subjectSetNamespace,
                subjectSetObject: subjectSetObject,
                subjectSetRelation: subjectSetRelation,
                maxDepth: maxDepth
            )
        )
    }

    public func create(
        _ query: OryContracts2.RelationTuples.Check.Openapi.Request.CreateQuery,
        _ request: OryContracts2.RelationTuples.Check.Openapi.Request.Create
    ) async throws(Ory.Failure) -> Ory.CheckPermissionResult {
        try await self.contract.relationTuples.check.openapi.create(query, request)
    }
}
