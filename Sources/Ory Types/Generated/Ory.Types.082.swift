public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportApiKeyRequest: Hashable, Sendable, JSON.Coded {
        public var actorId: String?
        public var ipRestriction: Ory.IPRestriction?
        public var metadata: JSON?
        public var name: String?
        public var rateLimitPolicy: Ory.RateLimitPolicy?
        public var rawKey: String?
        public var requestId: String?
        public var scopes: [String]?
        public var ttl: String?
        public var visibility: Ory.ImportApiKeyRequest.Visibility?

        public init(
            actorId: String? = nil,
            ipRestriction: Ory.IPRestriction? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            rateLimitPolicy: Ory.RateLimitPolicy? = nil,
            rawKey: String? = nil,
            requestId: String? = nil,
            scopes: [String]? = nil,
            ttl: String? = nil,
            visibility: Ory.ImportApiKeyRequest.Visibility? = nil
        ) {
            self.actorId = actorId
            self.ipRestriction = ipRestriction
            self.metadata = metadata
            self.name = name
            self.rateLimitPolicy = rateLimitPolicy
            self.rawKey = rawKey
            self.requestId = requestId
            self.scopes = scopes
            self.ttl = ttl
            self.visibility = visibility
        }
    }
}

extension Ory.ImportApiKeyRequest.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEY_VISIBILITY_UNSPECIFIED": .keyVisibilityUnspecified
            case "KEY_VISIBILITY_SECRET": .keyVisibilitySecret
            case "KEY_VISIBILITY_PUBLIC": .keyVisibilityPublic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keyVisibilityUnspecified: "KEY_VISIBILITY_UNSPECIFIED"
        case .keyVisibilitySecret: "KEY_VISIBILITY_SECRET"
        case .keyVisibilityPublic: "KEY_VISIBILITY_PUBLIC"
        case .other(let value): value
        }
    }
}

extension Ory.ImportApiKeyRequest {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyVisibilityUnspecified
        case keyVisibilitySecret
        case keyVisibilityPublic
        case other(String)
    }
}
