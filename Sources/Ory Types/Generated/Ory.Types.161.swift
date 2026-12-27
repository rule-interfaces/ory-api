public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentialsSamlConfig: Hashable, Sendable, JSON.Coded {
        public var providers: [Ory.IdentityWithCredentialsSamlConfigProvider]?

        public init(providers: [Ory.IdentityWithCredentialsSamlConfigProvider]? = nil) {
            self.providers = providers
        }
    }
}
