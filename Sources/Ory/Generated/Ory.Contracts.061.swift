import Ory_Contracts_1
public import Ory_Types

extension Ory.Path {
    public struct Credentials: Sendable {
        package let contract: OryContracts.API
    }
}

extension Ory.Path {
    public var credentials: Ory.Path.Credentials { .init(contract: contract) }
}

extension Ory.Path.Credentials {
    public func create(format: String? = nil, proof: Ory.VerifiableCredentialProof? = nil, types: [String]? = nil) async throws(Ory.Failure) -> Ory.VerifiableCredentialResponse {
        try await self.contract.credentials.create(OryContracts1.Credentials.Request.Create(format: format, proof: proof, types: types))
    }
}
