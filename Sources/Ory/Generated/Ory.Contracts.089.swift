import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService {
    public struct Errors: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService {
    public var errors: Ory.Path.SelfService.Errors { .init(contract: contract) }
}

extension Ory.Path.SelfService.Errors {
    public func get(id: String) async throws(Ory.Failure) -> Ory.FlowError { try await self.contract.selfService.errors.get(OryContracts2.SelfService.Errors.Request.GetQuery(id: id)) }
}
