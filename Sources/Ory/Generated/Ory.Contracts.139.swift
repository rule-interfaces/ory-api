public import Ory_Contracts_2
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
    public func get(
        _ query: OryContracts2.SelfService.Settings.Flows.Request.GetQuery,
        _ headers: OryContracts2.SelfService.Settings.Flows.Request.GetHeaders
    ) async throws(Ory.Failure) -> Ory.SettingsFlow {
        try await self.contract.selfService.settings.flows.get(query, headers)
    }
}
