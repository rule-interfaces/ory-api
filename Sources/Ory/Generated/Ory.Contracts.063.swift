import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.Elements {
    public struct Configuration: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.Elements {
    public var configuration: Ory.Path.Elements.Configuration { .init(contract: contract) }
}

extension Ory.Path.Elements.Configuration {
    public func get() async throws(Ory.Failure) -> Ory.ElementsConfiguration { try await self.contract.elements.configuration.get() }
}
