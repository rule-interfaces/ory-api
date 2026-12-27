public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonWebKey: Hashable, Sendable, JSON.Coded {
        public var kty: String
        public var alg: String?
        public var kid: String?
        public var use: String?
        @Rest
        public var additional: [String: JSON]

        public init(kty: String, alg: String? = nil, kid: String? = nil, use: String? = nil, additional: [String: JSON] = [:]) {
            self.kty = kty
            self.alg = alg
            self.kid = kid
            self.use = use
            self.additional = additional
        }
    }
}
