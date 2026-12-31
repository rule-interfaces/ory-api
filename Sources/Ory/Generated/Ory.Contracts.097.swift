import Ory_Contracts_2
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
    public func delete(id: String, cookie: String? = nil) async throws(Ory.Failure) {
        try await self.contract.selfService.login.test.delete(
            OryContracts2.SelfService.Login.Test.Request.DeleteQuery(id: id),
            OryContracts2.SelfService.Login.Test.Request.DeleteHeaders(cookie: cookie)
        )
    }
}
