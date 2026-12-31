import Ory_Contracts_2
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
    public func get(id: String, cookie: String? = nil) async throws(Ory.Failure) -> Ory.LoginFlow {
        try await self.contract.selfService.login.flows.get(OryContracts2.SelfService.Login.Flows.Request.GetQuery(id: id), OryContracts2.SelfService.Login.Flows.Request.GetHeaders(cookie: cookie))
    }
}
