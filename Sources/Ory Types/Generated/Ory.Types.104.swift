public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentialsWebAuthn: Hashable, Sendable, JSON.Coded {
        public var config: Ory.IdentityWithCredentialsWebAuthnConfig?

        public init(config: Ory.IdentityWithCredentialsWebAuthnConfig? = nil) {
            self.config = config
        }
    }
}
