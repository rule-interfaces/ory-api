public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifiableCredentialProof: Hashable, Sendable, JSON.Coded {
        public var jwt: String?
        public var proofType: String?

        public init(jwt: String? = nil, proofType: String? = nil) {
            self.jwt = jwt
            self.proofType = proofType
        }
    }
}
