import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Settings {
    public struct Browser: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Settings {
    public var browser: Ory.Path.SelfService.Settings.Browser { .init(contract: contract) }
}

extension Ory.Path.SelfService.Settings.Browser {
    public func get(returnTo: String? = nil, organization: String? = nil, cookie: String? = nil) async throws(Ory.Failure) -> Ory.SettingsFlow {
        try await self.contract.selfService.settings.browser.get(
            OryContracts2.SelfService.Settings.Browser.Request.GetQuery(returnTo: returnTo, organization: organization),
            OryContracts2.SelfService.Settings.Browser.Request.GetHeaders(cookie: cookie)
        )
    }
}
