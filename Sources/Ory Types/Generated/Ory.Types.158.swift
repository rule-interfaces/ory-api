public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentialsOidcConfig: Hashable, Sendable, JSON.Coded {
        public var providers: [Ory.IdentityWithCredentialsOidcConfigProvider]?

        public init(providers: [Ory.IdentityWithCredentialsOidcConfigProvider]? = nil) {
            self.providers = providers
        }
    }
}
