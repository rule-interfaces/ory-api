import Ory_Contracts_1
public import Ory_Types

extension Ory.Path {
    public struct Namespaces: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var namespaces: Ory.Path.Namespaces { .init(contract: contract) }
}

extension Ory.Path.Namespaces {
    public func list() async throws(Ory.Failure) -> Ory.RelationshipNamespaces { try await self.contract.namespaces.list() }
}
