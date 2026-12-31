import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Opl.Syntax {
    public struct Check: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Opl.Syntax {
    public var check: Ory.Path.Opl.Syntax.Check { .init(contract: contract) }
}

extension Ory.Path.Opl.Syntax.Check {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(_ request: String) async throws(Ory.Failure) -> Ory.CheckOplSyntaxResult { try await self.contract.opl.syntax.check.create(request) }
}
