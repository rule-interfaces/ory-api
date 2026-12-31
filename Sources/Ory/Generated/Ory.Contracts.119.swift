import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Registration {
    public struct Flows: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Registration {
    public var flows: Ory.Path.SelfService.Registration.Flows { .init(contract: contract) }
}

extension Ory.Path.SelfService.Registration.Flows {
    public func get(id: String, cookie: String? = nil) async throws(Ory.Failure) -> Ory.RegistrationFlow {
        try await self.contract.selfService.registration.flows.get(
            OryContracts2.SelfService.Registration.Flows.Request.GetQuery(id: id),
            OryContracts2.SelfService.Registration.Flows.Request.GetHeaders(cookie: cookie)
        )
    }
}
