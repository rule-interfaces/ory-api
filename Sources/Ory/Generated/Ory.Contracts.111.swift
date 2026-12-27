public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Login {
    public struct Browser: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Login {
    public var browser: Ory.Path.SelfService.Login.Browser { .init(contract: contract) }
}

extension Ory.Path.SelfService.Login.Browser {
    public func get(
        _ query: OryContracts2.SelfService.Login.Browser.Request.GetQuery,
        _ headers: OryContracts2.SelfService.Login.Browser.Request.GetHeaders
    ) async throws(Ory.Failure) -> Ory.LoginFlow {
        try await self.contract.selfService.login.browser.get(query, headers)
    }
}
