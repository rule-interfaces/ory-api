public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Login {
    public struct Flows: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Login {
    public var flows: Ory.Path.SelfService.Login.Flows { .init(contract: contract) }
}

extension Ory.Path.SelfService.Login.Flows {
    public func get(_ query: OryContracts2.SelfService.Login.Flows.Request.GetQuery, _ headers: OryContracts2.SelfService.Login.Flows.Request.GetHeaders) async throws(Ory.Failure) -> Ory.LoginFlow {
        try await self.contract.selfService.login.flows.get(query, headers)
    }
}
