public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentialsSaml: Hashable, Sendable, JSON.Coded {
        public var config: Ory.IdentityWithCredentialsSamlConfig?

        public init(config: Ory.IdentityWithCredentialsSamlConfig? = nil) {
            self.config = config
        }
    }
}
