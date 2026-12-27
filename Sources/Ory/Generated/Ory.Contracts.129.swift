import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Recovery {
    public struct Api: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Recovery {
    public var api: Ory.Path.SelfService.Recovery.Api { .init(contract: contract) }
}

extension Ory.Path.SelfService.Recovery.Api {
    public func get() async throws(Ory.Failure) -> Ory.RecoveryFlow { try await self.contract.selfService.recovery.api.get() }
}
