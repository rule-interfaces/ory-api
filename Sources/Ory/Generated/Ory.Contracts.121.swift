import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Settings {
    public struct Api: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Settings {
    public var api: Ory.Path.SelfService.Settings.Api { .init(contract: contract) }
}

extension Ory.Path.SelfService.Settings.Api {
    public func get(organization: String? = nil, xSessionToken: String? = nil) async throws(Ory.Failure) -> Ory.SettingsFlow {
        try await self.contract.selfService.settings.api.get(
            OryContracts2.SelfService.Settings.Api.Request.GetQuery(organization: organization),
            OryContracts2.SelfService.Settings.Api.Request.GetHeaders(xSessionToken: xSessionToken)
        )
    }
}
