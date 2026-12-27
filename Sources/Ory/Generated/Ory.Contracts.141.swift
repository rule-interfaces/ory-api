import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Verification {
    public struct Api: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Verification {
    public var api: Ory.Path.SelfService.Verification.Api { .init(contract: contract) }
}

extension Ory.Path.SelfService.Verification.Api {
    public func get(returnTo: String? = nil) async throws(Ory.Failure) -> Ory.VerificationFlow {
        try await self.contract.selfService.verification.api.get(OryContracts2.SelfService.Verification.Api.Request.GetQuery(returnTo: returnTo))
    }
}
