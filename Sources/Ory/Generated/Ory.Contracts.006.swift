import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.WellKnown {
    public struct OpenidConfiguration: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.WellKnown {
    public var openidConfiguration: Ory.Path.WellKnown.OpenidConfiguration { .init(contract: contract) }
}

extension Ory.Path.WellKnown.OpenidConfiguration {
    public func get() async throws(Ory.Failure) -> Ory.OidcConfiguration { try await self.contract.wellKnown.openidConfiguration.get() }
}
