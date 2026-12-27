public import Ory_Contracts_2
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
    public func get(
        _ query: OryContracts2.SelfService.Logout.Browser.Request.GetQuery,
        _ headers: OryContracts2.SelfService.Logout.Browser.Request.GetHeaders
    ) async throws(Ory.Failure) -> Ory.LogoutFlow {
        try await self.contract.selfService.logout.browser.get(query, headers)
    }
}
