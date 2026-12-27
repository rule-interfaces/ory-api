import Ory_Contracts_1
public import Ory_Types

extension Ory.Path.WellKnown {
    public struct Webauthn: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.WellKnown {
    public var webauthn: Ory.Path.WellKnown.Webauthn { .init(contract: contract) }
}

extension Ory.Path.WellKnown.Webauthn {
    public func get() async throws(Ory.Failure) -> Ory.WebAuthnRelatedOrigins { try await self.contract.wellKnown.webauthn.get() }
}
