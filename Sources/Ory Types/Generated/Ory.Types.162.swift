public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentialsTotpConfig: Hashable, Sendable, JSON.Coded {
        public var totpUrl: String?

        public init(totpUrl: String? = nil) {
            self.totpUrl = totpUrl
        }
    }
}
