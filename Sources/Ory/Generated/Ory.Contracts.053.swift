import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Admin {
    public struct TestLoginFlows: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Admin {
    public var testLoginFlows: Ory.Path.Admin.TestLoginFlows { .init(contract: contract) }
}

extension Ory.Path.Admin.TestLoginFlows {
    public func create(providerId: String) async throws(Ory.Failure) -> Ory.LoginFlow {
        try await self.contract.admin.testLoginFlows.create(OryContracts1.Admin.TestLoginFlows.Request.Create(providerId: providerId))
    }
}
