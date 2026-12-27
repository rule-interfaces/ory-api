public import Ory_Types

extension Ory.Path.SelfService {
    public struct FedCm: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService {
    public var fedCm: Ory.Path.SelfService.FedCm { .init(contract: contract) }
}
