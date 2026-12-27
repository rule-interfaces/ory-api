public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentialsPassword: Hashable, Sendable, JSON.Coded {
        public var config: Ory.IdentityWithCredentialsPasswordConfig?

        public init(config: Ory.IdentityWithCredentialsPasswordConfig? = nil) {
            self.config = config
        }
    }
}
