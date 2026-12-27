import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.WellKnown {
    public struct WebauthnJs: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.WellKnown {
    public var webauthnJs: Ory.Path.WellKnown.WebauthnJs { .init(contract: contract) }
}

extension Ory.Path.WellKnown.WebauthnJs {
    public func get() async throws(Ory.Failure) -> String { try await self.contract.wellKnown.webauthnJs.get() }
}
