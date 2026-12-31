import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Logout {
    public struct Browser: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Logout {
    public var browser: Ory.Path.SelfService.Logout.Browser { .init(contract: contract) }
}

extension Ory.Path.SelfService.Logout.Browser {
    public func get(returnTo: String? = nil, cookie: String? = nil) async throws(Ory.Failure) -> Ory.LogoutFlow {
        try await self.contract.selfService.logout.browser.get(
            OryContracts2.SelfService.Logout.Browser.Request.GetQuery(returnTo: returnTo),
            OryContracts2.SelfService.Logout.Browser.Request.GetHeaders(cookie: cookie)
        )
    }
}
