public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Verification {
    public struct Flows: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Verification {
    public var flows: Ory.Path.SelfService.Verification.Flows { .init(contract: contract) }
}

extension Ory.Path.SelfService.Verification.Flows {
    public func get(
        _ query: OryContracts2.SelfService.Verification.Flows.Request.GetQuery,
        _ headers: OryContracts2.SelfService.Verification.Flows.Request.GetHeaders
    ) async throws(Ory.Failure) -> Ory.VerificationFlow {
        try await self.contract.selfService.verification.flows.get(query, headers)
    }
}
