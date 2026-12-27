public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportedApiKey: Hashable, Sendable, JSON.Coded {
        public var actorId: String?
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ipRestriction: Ory.IPRestriction?
        public var keyId: String?
        public var lastUsedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?
        public var name: String?
        public var rateLimitPolicy: Ory.RateLimitPolicy?
        public var revocationDescription: String?
        public var revocationReason: Ory.ImportedApiKey.RevocationReason?
        public var scopes: [String]?
        public var status: Ory.ImportedApiKey.Status?
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: Ory.ImportedApiKey.Visibility?

        public init(
            actorId: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ipRestriction: Ory.IPRestriction? = nil,
            keyId: String? = nil,
            lastUsedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            rateLimitPolicy: Ory.RateLimitPolicy? = nil,
            revocationDescription: String? = nil,
            revocationReason: Ory.ImportedApiKey.RevocationReason? = nil,
            scopes: [String]? = nil,
            status: Ory.ImportedApiKey.Status? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibility: Ory.ImportedApiKey.Visibility? = nil
        ) {
            self.actorId = actorId
            self.createTime = createTime
            self.expireTime = expireTime
            self.ipRestriction = ipRestriction
            self.keyId = keyId
            self.lastUsedTime = lastUsedTime
            self.metadata = metadata
            self.name = name
            self.rateLimitPolicy = rateLimitPolicy
            self.revocationDescription = revocationDescription
            self.revocationReason = revocationReason
            self.scopes = scopes
            self.status = status
            self.updateTime = updateTime
            self.visibility = visibility
        }
    }
}

extension Ory.ImportedApiKey.RevocationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REVOCATION_REASON_UNSPECIFIED": .revocationReasonUnspecified
            case "REVOCATION_REASON_KEY_COMPROMISE": .revocationReasonKeyCompromise
            case "REVOCATION_REASON_AFFILIATION_CHANGED": .revocationReasonAffiliationChanged
            case "REVOCATION_REASON_SUPERSEDED": .revocationReasonSuperseded
            case "REVOCATION_REASON_PRIVILEGE_WITHDRAWN": .revocationReasonPrivilegeWithdrawn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .revocationReasonUnspecified: "REVOCATION_REASON_UNSPECIFIED"
        case .revocationReasonKeyCompromise: "REVOCATION_REASON_KEY_COMPROMISE"
        case .revocationReasonAffiliationChanged: "REVOCATION_REASON_AFFILIATION_CHANGED"
        case .revocationReasonSuperseded: "REVOCATION_REASON_SUPERSEDED"
        case .revocationReasonPrivilegeWithdrawn: "REVOCATION_REASON_PRIVILEGE_WITHDRAWN"
        case .other(let value): value
        }
    }
}

extension Ory.ImportedApiKey.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEY_STATUS_UNSPECIFIED": .keyStatusUnspecified
            case "KEY_STATUS_ACTIVE": .keyStatusActive
            case "KEY_STATUS_REVOKED": .keyStatusRevoked
            case "KEY_STATUS_EXPIRED": .keyStatusExpired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keyStatusUnspecified: "KEY_STATUS_UNSPECIFIED"
        case .keyStatusActive: "KEY_STATUS_ACTIVE"
        case .keyStatusRevoked: "KEY_STATUS_REVOKED"
        case .keyStatusExpired: "KEY_STATUS_EXPIRED"
        case .other(let value): value
        }
    }
}

extension Ory.ImportedApiKey.Visibility {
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

extension Ory.ImportedApiKey {
    public enum RevocationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case revocationReasonUnspecified
        case revocationReasonKeyCompromise
        case revocationReasonAffiliationChanged
        case revocationReasonSuperseded
        case revocationReasonPrivilegeWithdrawn
        case other(String)
    }
}

extension Ory.ImportedApiKey {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyStatusUnspecified
        case keyStatusActive
        case keyStatusRevoked
        case keyStatusExpired
        case other(String)
    }
}

extension Ory.ImportedApiKey {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyVisibilityUnspecified
        case keyVisibilitySecret
        case keyVisibilityPublic
        case other(String)
    }
}
