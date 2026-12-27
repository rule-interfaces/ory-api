public import Ory_Contracts_2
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
    public func get(_ query: OryContracts2.SelfService.Login.Api.Request.GetQuery, _ headers: OryContracts2.SelfService.Login.Api.Request.GetHeaders) async throws(Ory.Failure) -> Ory.LoginFlow {
        try await self.contract.selfService.login.api.get(query, headers)
    }
}
