public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService {
    public struct Settings: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService {
    public var settings: Ory.Path.SelfService.Settings { .init(contract: contract) }
}

extension Ory.Path.SelfService.Settings {
    public func update(
        _ query: OryContracts2.SelfService.Settings.Request.UpdateQuery,
        _ headers: OryContracts2.SelfService.Settings.Request.UpdateHeaders,
        _ request: Ory.UpdateSettingsFlowBody
    ) async throws(Ory.Failure) -> Ory.SettingsFlow {
        try await self.contract.selfService.settings.update(query, headers, request)
    }
}
