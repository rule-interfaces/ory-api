import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Logout {
    public struct Api: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Logout {
    public var api: Ory.Path.SelfService.Logout.Api { .init(contract: contract) }
}

extension Ory.Path.SelfService.Logout.Api {
    public func delete(sessionToken: String) async throws(Ory.Failure) {
        try await self.contract.selfService.logout.api.delete(OryContracts2.SelfService.Logout.Api.Request.Delete(sessionToken: sessionToken))
    }
}
