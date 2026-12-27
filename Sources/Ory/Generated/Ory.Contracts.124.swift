public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService {
    public struct Verification: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService {
    public var verification: Ory.Path.SelfService.Verification { .init(contract: contract) }
}

extension Ory.Path.SelfService.Verification {
    public func update(
        _ query: OryContracts2.SelfService.Verification.Request.UpdateQuery,
        _ headers: OryContracts2.SelfService.Verification.Request.UpdateHeaders,
        _ request: Ory.UpdateVerificationFlowBody
    ) async throws(Ory.Failure) -> Ory.VerificationFlow {
        try await self.contract.selfService.verification.update(query, headers, request)
    }
}
