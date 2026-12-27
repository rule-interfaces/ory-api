import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Verification {
    public struct Browser: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Verification {
    public var browser: Ory.Path.SelfService.Verification.Browser { .init(contract: contract) }
}

extension Ory.Path.SelfService.Verification.Browser {
    public func get(returnTo: String? = nil) async throws(Ory.Failure) -> Ory.VerificationFlow {
        try await self.contract.selfService.verification.browser.get(OryContracts2.SelfService.Verification.Browser.Request.GetQuery(returnTo: returnTo))
    }
}
