import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.WellKnown {
    public struct JwksJson: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.WellKnown {
    public var jwksJson: Ory.Path.WellKnown.JwksJson { .init(contract: contract) }
}

extension Ory.Path.WellKnown.JwksJson {
    public func get() async throws(Ory.Failure) -> Ory.JsonWebKeySet { try await self.contract.wellKnown.jwksJson.get() }
}
