public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentialsTotp: Hashable, Sendable, JSON.Coded {
        public var config: Ory.IdentityWithCredentialsTotpConfig?

        public init(config: Ory.IdentityWithCredentialsTotpConfig? = nil) {
            self.config = config
        }
    }
}
