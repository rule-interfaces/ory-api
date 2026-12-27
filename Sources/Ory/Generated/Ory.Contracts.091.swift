import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.SelfService.FedCm {
    public struct Parameters: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService.FedCm {
    public var parameters: Ory.Path.SelfService.FedCm.Parameters { .init(contract: contract) }
}

extension Ory.Path.SelfService.FedCm.Parameters {
    public func get() async throws(Ory.Failure) -> Ory.CreateFedcmFlowResponse { try await self.contract.selfService.fedCm.parameters.get() }
}
