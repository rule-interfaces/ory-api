import Ory_Contracts_2
public import Ory_Types

extension Ory.Path.V2alpha1.DerivedKeys {
    public struct JwksJson: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path.V2alpha1.DerivedKeys {
    public var jwksJson: Ory.Path.V2alpha1.DerivedKeys.JwksJson { .init(contract: contract) }
}

extension Ory.Path.V2alpha1.DerivedKeys.JwksJson {
    public func get() async throws(Ory.Failure) -> Ory.GetJWKSResponse { try await self.contract.v2alpha1.derivedKeys.jwksJson.get() }
}
