import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Login {
    public struct Api: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Login {
    public var api: Ory.Path.SelfService.Login.Api { .init(contract: contract) }
}

extension Ory.Path.SelfService.Login.Api {
    public func get(
        refresh: Bool? = nil,
        aal: String? = nil,
        returnSessionTokenExchangeCode: Bool? = nil,
        returnTo: String? = nil,
        organization: String? = nil,
        via: String? = nil,
        identitySchema: String? = nil,
        xSessionToken: String? = nil
    ) async throws(Ory.Failure) -> Ory.LoginFlow {
        try await self.contract.selfService.login.api.get(
            OryContracts2.SelfService.Login.Api.Request.GetQuery(
                refresh: refresh,
                aal: aal,
                returnSessionTokenExchangeCode: returnSessionTokenExchangeCode,
                returnTo: returnTo,
                organization: organization,
                via: via,
                identitySchema: identitySchema
            ),
            OryContracts2.SelfService.Login.Api.Request.GetHeaders(xSessionToken: xSessionToken)
        )
    }
}
