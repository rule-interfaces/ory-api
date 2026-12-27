public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService {
    public struct Logout: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService {
    public var logout: Ory.Path.SelfService.Logout { .init(contract: contract) }
}

extension Ory.Path.SelfService.Logout {
    public func get(_ query: OryContracts2.SelfService.Logout.Request.GetQuery, _ headers: OryContracts2.SelfService.Logout.Request.GetHeaders) async throws(Ory.Failure) {
        try await self.contract.selfService.logout.get(query, headers)
    }
}
