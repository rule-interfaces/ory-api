import Ory_Contracts_2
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
        refresh: Bool? = nil,
        aal: String? = nil,
        returnTo: String? = nil,
        loginChallenge: String? = nil,
        organization: String? = nil,
        via: String? = nil,
        identitySchema: String? = nil,
        cookie: String? = nil
    ) async throws(Ory.Failure) -> Ory.LoginFlow {
        try await self.contract.selfService.login.browser.get(
            OryContracts2.SelfService.Login.Browser.Request.GetQuery(
                refresh: refresh,
                aal: aal,
                returnTo: returnTo,
                loginChallenge: loginChallenge,
                organization: organization,
                via: via,
                identitySchema: identitySchema
            ),
            OryContracts2.SelfService.Login.Browser.Request.GetHeaders(cookie: cookie)
        )
    }
}
