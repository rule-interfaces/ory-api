import Ory_Contracts_2
public import Ory_Types

extension Ory.Path {
    public struct RelationTuples: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var relationTuples: Ory.Path.RelationTuples { .init(contract: contract) }
}

extension Ory.Path.RelationTuples {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        namespace: String? = nil,
        object: String? = nil,
        relation: String? = nil,
        subjectId: String? = nil,
        subjectSetNamespace: String? = nil,
        subjectSetObject: String? = nil,
        subjectSetRelation: String? = nil
    ) async throws(Ory.Failure) -> Ory.Relationships {
        try await self.contract.relationTuples.list(
            OryContracts2.RelationTuples.Request.ListQuery(
                pageSize: pageSize,
                pageToken: pageToken,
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
