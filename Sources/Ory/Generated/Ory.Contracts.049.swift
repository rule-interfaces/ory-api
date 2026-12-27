import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin {
    public struct RelationTuples: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin {
    public var relationTuples: Ory.Path.Admin.RelationTuples { .init(contract: contract) }
}

extension Ory.Path.Admin.RelationTuples {
    public func create(
        namespace: String? = nil,
        object: String? = nil,
        relation: String? = nil,
        subjectId: String? = nil,
        subjectSet: Ory.SubjectSet? = nil
    ) async throws(Ory.Failure) -> Ory.Relationship {
        try await self.contract.admin.relationTuples.create(
            OryContracts1.Admin.RelationTuples.Request.Create(namespace: namespace, object: object, relation: relation, subjectId: subjectId, subjectSet: subjectSet)
        )
    }

    public func update(_ request: [Ory.RelationshipPatch]) async throws(Ory.Failure) { try await self.contract.admin.relationTuples.update(request) }

    public func delete(
        namespace: String? = nil,
        object: String? = nil,
        relation: String? = nil,
        subjectId: String? = nil,
        subjectSetNamespace: String? = nil,
        subjectSetObject: String? = nil,
        subjectSetRelation: String? = nil
    ) async throws(Ory.Failure) {
        try await self.contract.admin.relationTuples.delete(
            OryContracts1.Admin.RelationTuples.Request.DeleteQuery(
                namespace: namespace,
                object: object,
                relation: relation,
                subjectId: subjectId,
                subjectSetNamespace: subjectSetNamespace,
                subjectSetObject: subjectSetObject,
                subjectSetRelation: subjectSetRelation
            )
        )
    }
}
