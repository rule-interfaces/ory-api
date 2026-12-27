public import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.Login {
    public struct Test: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.Login {
    public var test: Ory.Path.SelfService.Login.Test { .init(contract: contract) }
}

extension Ory.Path.SelfService.Login.Test {
    public func delete(_ query: OryContracts2.SelfService.Login.Test.Request.DeleteQuery, _ headers: OryContracts2.SelfService.Login.Test.Request.DeleteHeaders) async throws(Ory.Failure) {
        try await self.contract.selfService.login.test.delete(query, headers)
    }
}
