public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJWKSResponse: Hashable, Sendable, JSON.Coded {
        public var jwks: Ory.GetJWKSResponse.Jwks?

        public init(jwks: Ory.GetJWKSResponse.Jwks? = nil) {
            self.jwks = jwks
        }
    }
}

extension Ory.GetJWKSResponse.Jwks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keys: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var kty: String
        public var alg: String?
        public var crv: String?
        public var e: String?
        public var n: String?
        public var use: String?
        public var x: String?
        public var y: String?

        public init(kid: String, kty: String, alg: String? = nil, crv: String? = nil, e: String? = nil, n: String? = nil, use: String? = nil, x: String? = nil, y: String? = nil) {
            self.kid = kid
            self.kty = kty
            self.alg = alg
            self.crv = crv
            self.e = e
            self.n = n
            self.use = use
            self.x = x
            self.y = y
        }
    }
}

extension Ory.GetJWKSResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Jwks: Hashable, Sendable, JSON.Coded {
        public var keys: [Ory.GetJWKSResponse.Jwks.Keys]

        public init(keys: [Ory.GetJWKSResponse.Jwks.Keys]) {
            self.keys = keys
        }
    }
}
