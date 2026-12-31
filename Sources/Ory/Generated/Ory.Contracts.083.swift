import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.RelationTuples {
    public struct Check: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.RelationTuples {
    public var check: Ory.Path.RelationTuples.Check { .init(contract: contract) }
}

extension Ory.Path.RelationTuples.Check {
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
        try await self.contract.relationTuples.check.get(
            OryContracts2.RelationTuples.Check.Request.GetQuery(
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
        maxDepth: Int64? = nil,
        namespace: String? = nil,
        object: String? = nil,
        relation: String? = nil,
        subjectId: String? = nil,
        subjectSet: Ory.SubjectSet? = nil
    ) async throws(Ory.Failure) -> Ory.CheckPermissionResult {
        try await self.contract.relationTuples.check.create(
            OryContracts2.RelationTuples.Check.Request.CreateQuery(maxDepth: maxDepth),
            OryContracts2.RelationTuples.Check.Request.Create(namespace: namespace, object: object, relation: relation, subjectId: subjectId, subjectSet: subjectSet)
        )
    }
}
