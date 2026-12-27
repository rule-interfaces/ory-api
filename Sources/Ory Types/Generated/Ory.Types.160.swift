public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentialsPasswordConfig: Hashable, Sendable, JSON.Coded {
        public var hashedPassword: String?
        public var password: String?
        public var usePasswordMigrationHook: Bool?

        public init(hashedPassword: String? = nil, password: String? = nil, usePasswordMigrationHook: Bool? = nil) {
            self.hashedPassword = hashedPassword
            self.password = password
            self.usePasswordMigrationHook = usePasswordMigrationHook
        }
    }
}
