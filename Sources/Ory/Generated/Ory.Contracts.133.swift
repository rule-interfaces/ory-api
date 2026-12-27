import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Registration {
    public struct Api: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Registration {
    public var api: Ory.Path.SelfService.Registration.Api { .init(contract: contract) }
}

extension Ory.Path.SelfService.Registration.Api {
    public func get(
        returnSessionTokenExchangeCode: Bool? = nil,
        returnTo: String? = nil,
        organization: String? = nil,
        identitySchema: String? = nil
    ) async throws(Ory.Failure) -> Ory.RegistrationFlow {
        try await self.contract.selfService.registration.api.get(
            OryContracts2.SelfService.Registration.Api.Request.GetQuery(
                returnSessionTokenExchangeCode: returnSessionTokenExchangeCode,
                returnTo: returnTo,
                organization: organization,
                identitySchema: identitySchema
            )
        )
    }
}
