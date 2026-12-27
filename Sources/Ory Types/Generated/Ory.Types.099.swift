public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentialsOidc: Hashable, Sendable, JSON.Coded {
        public var config: Ory.IdentityWithCredentialsOidcConfig?

        public init(config: Ory.IdentityWithCredentialsOidcConfig? = nil) {
            self.config = config
        }
    }
}
