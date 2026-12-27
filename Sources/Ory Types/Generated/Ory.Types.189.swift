import Coder_Macros
public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityCredentialsWebAuthnAttestation: Hashable, Sendable, JSON.Coded {
        public var authenticatorData: [Int64]?
        @Named("client_dataJSON")
        public var clientDataJson: [Int64]?
        public var clientDataHash: [Int64]?
        public var object: [Int64]?
        public var publicKeyAlgorithm: Int64?

        public init(authenticatorData: [Int64]? = nil, clientDataJson: [Int64]? = nil, clientDataHash: [Int64]? = nil, object: [Int64]? = nil, publicKeyAlgorithm: Int64? = nil) {
            self.authenticatorData = authenticatorData
            self.clientDataJson = clientDataJson
            self.clientDataHash = clientDataHash
            self.object = object
            self.publicKeyAlgorithm = publicKeyAlgorithm
        }
    }
}
