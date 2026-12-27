public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService {
    public struct Login: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService {
    public var login: Ory.Path.SelfService.Login { .init(contract: contract) }
}

extension Ory.Path.SelfService.Login {
    public func update(
        _ query: OryContracts2.SelfService.Login.Request.UpdateQuery,
        _ headers: OryContracts2.SelfService.Login.Request.UpdateHeaders,
        _ request: Ory.UpdateLoginFlowBody
    ) async throws(Ory.Failure) -> Ory.SuccessfulNativeLogin {
        try await self.contract.selfService.login.update(query, headers, request)
    }
}
