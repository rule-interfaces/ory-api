import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.RelationTuples {
    public struct Expand: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.RelationTuples {
    public var expand: Ory.Path.RelationTuples.Expand { .init(contract: contract) }
}

extension Ory.Path.RelationTuples.Expand {
    public func get(namespace: String, object: String, relation: String, maxDepth: Int64? = nil) async throws(Ory.Failure) -> Ory.ExpandedPermissionTree {
        try await self.contract.relationTuples.expand.get(OryContracts2.RelationTuples.Expand.Request.GetQuery(namespace: namespace, object: object, relation: relation, maxDepth: maxDepth))
    }
}
