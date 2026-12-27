import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Recovery {
    public struct Browser: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Recovery {
    public var browser: Ory.Path.SelfService.Recovery.Browser { .init(contract: contract) }
}

extension Ory.Path.SelfService.Recovery.Browser {
    public func get(returnTo: String? = nil, skipSettings: String? = nil) async throws(Ory.Failure) -> Ory.RecoveryFlow {
        try await self.contract.selfService.recovery.browser.get(OryContracts2.SelfService.Recovery.Browser.Request.GetQuery(returnTo: returnTo, skipSettings: skipSettings))
    }
}
