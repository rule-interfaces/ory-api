public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentialsPasskey: Hashable, Sendable, JSON.Coded {
        public var config: Ory.IdentityWithCredentialsPasskeyConfig?

        public init(config: Ory.IdentityWithCredentialsPasskeyConfig? = nil) {
            self.config = config
        }
    }
}
