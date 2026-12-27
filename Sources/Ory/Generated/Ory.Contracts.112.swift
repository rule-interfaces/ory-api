public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService {
    public struct Recovery: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService {
    public var recovery: Ory.Path.SelfService.Recovery { .init(contract: contract) }
}

extension Ory.Path.SelfService.Recovery {
    public func update(
        _ query: OryContracts2.SelfService.Recovery.Request.UpdateQuery,
        _ headers: OryContracts2.SelfService.Recovery.Request.UpdateHeaders,
        _ request: Ory.UpdateRecoveryFlowBody
    ) async throws(Ory.Failure) -> Ory.RecoveryFlow {
        try await self.contract.selfService.recovery.update(query, headers, request)
    }
}
