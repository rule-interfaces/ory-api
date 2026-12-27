public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Recovery {
    public struct Flows: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Recovery {
    public var flows: Ory.Path.SelfService.Recovery.Flows { .init(contract: contract) }
}

extension Ory.Path.SelfService.Recovery.Flows {
    public func get(
        _ query: OryContracts2.SelfService.Recovery.Flows.Request.GetQuery,
        _ headers: OryContracts2.SelfService.Recovery.Flows.Request.GetHeaders
    ) async throws(Ory.Failure) -> Ory.RecoveryFlow {
        try await self.contract.selfService.recovery.flows.get(query, headers)
    }
}
