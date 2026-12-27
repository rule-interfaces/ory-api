public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedOAuth2JwtGrantJsonWebKey: Hashable, Sendable, JSON.Coded {
        public var kid: String?
        public var set: String?

        public init(kid: String? = nil, set: String? = nil) {
            self.kid = kid
            self.set = set
        }
    }
}
