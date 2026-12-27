import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Registration {
    public struct Browser: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Registration {
    public var browser: Ory.Path.SelfService.Registration.Browser { .init(contract: contract) }
}

extension Ory.Path.SelfService.Registration.Browser {
    public func get(
        returnTo: String? = nil,
        loginChallenge: String? = nil,
        afterVerificationReturnTo: String? = nil,
        organization: String? = nil,
        identitySchema: String? = nil
    ) async throws(Ory.Failure) -> Ory.RegistrationFlow {
        try await self.contract.selfService.registration.browser.get(
            OryContracts2.SelfService.Registration.Browser.Request.GetQuery(
                returnTo: returnTo,
                loginChallenge: loginChallenge,
                afterVerificationReturnTo: afterVerificationReturnTo,
                organization: organization,
                identitySchema: identitySchema
            )
        )
    }
}
