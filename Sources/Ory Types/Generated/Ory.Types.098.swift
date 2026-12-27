public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminIdentityImportCredentialsLookupSecret: Hashable, Sendable, JSON.Coded {
        public var config: Ory.AdminIdentityImportCredentialsLookupSecretConfig?

        public init(config: Ory.AdminIdentityImportCredentialsLookupSecretConfig? = nil) {
            self.config = config
        }
    }
}
