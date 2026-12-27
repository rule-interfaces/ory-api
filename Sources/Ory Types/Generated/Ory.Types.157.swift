public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminIdentityImportCredentialsLookupSecretConfig: Hashable, Sendable, JSON.Coded {
        public var codes: [Ory.IdentityCredentialsLookupSecretCode]?

        public init(codes: [Ory.IdentityCredentialsLookupSecretCode]? = nil) {
            self.codes = codes
        }
    }
}
