public import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin.Recovery {
    public struct Link: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin.Recovery {
    public var link: Ory.Path.Admin.Recovery.Link { .init(contract: contract) }
}

extension Ory.Path.Admin.Recovery.Link {
    public func create(
        _ query: OryContracts1.Admin.Recovery.Link.Request.CreateQuery,
        _ request: OryContracts1.Admin.Recovery.Link.Request.Create
    ) async throws(Ory.Failure) -> Ory.RecoveryLinkForIdentity {
        try await self.contract.admin.recovery.link.create(query, request)
    }
}
