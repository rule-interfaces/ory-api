import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Settings {
    public struct Flows: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Settings {
    public var flows: Ory.Path.SelfService.Settings.Flows { .init(contract: contract) }
}

extension Ory.Path.SelfService.Settings.Flows {
    public func get(id: String, xSessionToken: String? = nil, cookie: String? = nil) async throws(Ory.Failure) -> Ory.SettingsFlow {
        try await self.contract.selfService.settings.flows.get(
            OryContracts2.SelfService.Settings.Flows.Request.GetQuery(id: id),
            OryContracts2.SelfService.Settings.Flows.Request.GetHeaders(xSessionToken: xSessionToken, cookie: cookie)
        )
    }
}
