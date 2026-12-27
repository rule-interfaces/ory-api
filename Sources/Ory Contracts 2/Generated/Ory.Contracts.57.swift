import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts2.V2alpha1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func batchVerify(
                _ headers: OryContracts2.V2alpha1.Admin.ApiKeys.Request.BatchVerifyHeaders,
                _ request: OryContracts2.V2alpha1.Admin.ApiKeys.Request.BatchVerify
            ) async throws(Ory.Failure) -> Ory.BatchVerifyApiKeysResponse
            func derive(_ request: OryContracts2.V2alpha1.Admin.ApiKeys.Request.Derive) async throws(Ory.Failure) -> Ory.DeriveTokenResponse
            func verify(
                _ headers: OryContracts2.V2alpha1.Admin.ApiKeys.Request.VerifyHeaders,
                _ request: OryContracts2.V2alpha1.Admin.ApiKeys.Request.Verify
            ) async throws(Ory.Failure) -> Ory.VerifyApiKeyResponse
        }
    }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys: HTTP.Interface {}

extension OryContracts2.V2alpha1.Admin.ApiKeys.BatchVerify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2alpha1/admin/apiKeys:batchVerify"
        HTTP.Header.record(OryContracts2.V2alpha1.Admin.ApiKeys.Request.BatchVerifyHeaders.self)
        HTTP.Body.json(OryContracts2.V2alpha1.Admin.ApiKeys.Request.BatchVerify.self)
    }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Derive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2alpha1/admin/apiKeys:derive"
        HTTP.Body.json(OryContracts2.V2alpha1.Admin.ApiKeys.Request.Derive.self)
    }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2alpha1/admin/apiKeys:verify"
        HTTP.Header.record(OryContracts2.V2alpha1.Admin.ApiKeys.Request.VerifyHeaders.self)
        HTTP.Body.json(OryContracts2.V2alpha1.Admin.ApiKeys.Request.Verify.self)
    }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys {
    public enum Request {}
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Request {
    public struct BatchVerifyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cacheControl: String?
        public var pragma: String?

        public init(cacheControl: String? = nil, pragma: String? = nil) {
            self.cacheControl = cacheControl
            self.pragma = pragma
        }
    }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchVerify: Hashable, Sendable, JSON.Coded {
        public var requests: [Ory.VerifyApiKeyRequest]?

        public init(requests: [Ory.VerifyApiKeyRequest]? = nil) {
            self.requests = requests
        }
    }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Derive: Hashable, Sendable, JSON.Coded {
        public var algorithm: OryContracts2.V2alpha1.Admin.ApiKeys.Request.Derive.Algorithm?
        public var audiences: [String]?
        public var credential: String?
        public var customClaims: JSON?
        public var scopes: [String]?
        public var ttl: String?

        public init(
            algorithm: OryContracts2.V2alpha1.Admin.ApiKeys.Request.Derive.Algorithm? = nil,
            audiences: [String]? = nil,
            credential: String? = nil,
            customClaims: JSON? = nil,
            scopes: [String]? = nil,
            ttl: String? = nil
        ) {
            self.algorithm = algorithm
            self.audiences = audiences
            self.credential = credential
            self.customClaims = customClaims
            self.scopes = scopes
            self.ttl = ttl
        }
    }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Request {
    public struct VerifyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cacheControl: String?
        public var pragma: String?

        public init(cacheControl: String? = nil, pragma: String? = nil) {
            self.cacheControl = cacheControl
            self.pragma = pragma
        }
    }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verify: Hashable, Sendable, JSON.Coded {
        public var credential: String?
        public var expectedAudiences: [String]?

        public init(credential: String? = nil, expectedAudiences: [String]? = nil) {
            self.credential = credential
            self.expectedAudiences = expectedAudiences
        }
    }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Request.BatchVerifyHeaders {
    public static var names: [String] { ["Cache-Control", "Pragma"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl, pragma: values.pragma)
    }

    public var values: Values { .init(cacheControl: cacheControl, pragma: pragma) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Request.BatchVerifyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("Pragma")
        public var pragma: String?

        public init(cacheControl: String? = nil, pragma: String? = nil) {
            self.cacheControl = cacheControl
            self.pragma = pragma
        }
    }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Request.Derive.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOKEN_ALGORITHM_UNSPECIFIED": .tokenAlgorithmUnspecified
            case "TOKEN_ALGORITHM_JWT": .tokenAlgorithmJwt
            case "TOKEN_ALGORITHM_MACAROON": .tokenAlgorithmMacaroon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tokenAlgorithmUnspecified: "TOKEN_ALGORITHM_UNSPECIFIED"
        case .tokenAlgorithmJwt: "TOKEN_ALGORITHM_JWT"
        case .tokenAlgorithmMacaroon: "TOKEN_ALGORITHM_MACAROON"
        case .other(let value): value
        }
    }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Request.Derive {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tokenAlgorithmUnspecified
        case tokenAlgorithmJwt
        case tokenAlgorithmMacaroon
        case other(String)
    }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Request.VerifyHeaders {
    public static var names: [String] { ["Cache-Control", "Pragma"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl, pragma: values.pragma)
    }

    public var values: Values { .init(cacheControl: cacheControl, pragma: pragma) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.V2alpha1.Admin.ApiKeys.Request.VerifyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("Pragma")
        public var pragma: String?

        public init(cacheControl: String? = nil, pragma: String? = nil) {
            self.cacheControl = cacheControl
            self.pragma = pragma
        }
    }
}
