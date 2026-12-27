public import Ory_Types

extension Ory.Path.SelfService {
    public struct Methods: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.SelfService {
    public var methods: Ory.Path.SelfService.Methods { .init(contract: contract) }
}
