public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService {
    public struct Registration: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService {
    public var registration: Ory.Path.SelfService.Registration { .init(contract: contract) }
}

extension Ory.Path.SelfService.Registration {
    public func update(
        _ query: OryContracts2.SelfService.Registration.Request.UpdateQuery,
        _ headers: OryContracts2.SelfService.Registration.Request.UpdateHeaders,
        _ request: Ory.UpdateRegistrationFlowBody
    ) async throws(Ory.Failure) -> Ory.SuccessfulNativeRegistration {
        try await self.contract.selfService.registration.update(query, headers, request)
    }
}
