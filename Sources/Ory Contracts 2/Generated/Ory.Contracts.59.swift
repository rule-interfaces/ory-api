public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Ory_Types

extension OryContracts2.V2alpha1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IssuedApiKeys: IssuedApiKeys.Interface, Sendable {
        public protocol Interface {
            func revoke(keyId: String, _ request: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Revoke) async throws(Ory.Failure)
            func rotate(keyId: String, _ request: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Rotate) async throws(Ory.Failure) -> Ory.RotateIssuedApiKeyResponse
            func list(_ query: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.ListQuery) async throws(Ory.Failure) -> Ory.ListIssuedApiKeysResponse
            func create(_ request: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Create) async throws(Ory.Failure) -> Ory.IssueApiKeyResponse
            func get(keyId: String) async throws(Ory.Failure) -> Ory.IssuedApiKey
            func update(
                keyId: String,
                _ query: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.UpdateQuery,
                _ request: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update
            ) async throws(Ory.Failure) -> Ory.IssuedApiKey
        }
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys: HTTP.Interface {}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2alpha1/admin/issuedApiKeys"
        HTTP.Query.form(OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.ListQuery.self)
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2alpha1/admin/issuedApiKeys"
        HTTP.Body.json(OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Create.self)
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2alpha1/admin/issuedApiKeys"
        \.keyId
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2alpha1/admin/issuedApiKeys"
        \.keyId
        HTTP.Query.form(OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.UpdateQuery.self)
        HTTP.Body.json(OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update.self)
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Revoke: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2alpha1/admin/issuedApiKeys"
        HTTP.Segment.Value<String>(ending: ":revoke")
        HTTP.Body.json(OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Revoke.self)
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Rotate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2alpha1/admin/issuedApiKeys"
        HTTP.Segment.Value<String>(ending: ":rotate")
        HTTP.Body.json(OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Rotate.self)
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys {
    public enum Request {}
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int32?
        public var pageToken: String?
        public var filter: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, filter: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.filter = filter
        }
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actorId: String?
        public var ipRestriction: Ory.IPRestriction?
        public var metadata: JSON?
        public var name: String?
        public var rateLimitPolicy: Ory.RateLimitPolicy?
        public var requestId: String?
        public var scopes: [String]?
        public var ttl: String?
        public var visibility: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Create.Visibility?

        public init(
            actorId: String? = nil,
            ipRestriction: Ory.IPRestriction? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            rateLimitPolicy: Ory.RateLimitPolicy? = nil,
            requestId: String? = nil,
            scopes: [String]? = nil,
            ttl: String? = nil,
            visibility: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Create.Visibility? = nil
        ) {
            self.actorId = actorId
            self.ipRestriction = ipRestriction
            self.metadata = metadata
            self.name = name
            self.rateLimitPolicy = rateLimitPolicy
            self.requestId = requestId
            self.scopes = scopes
            self.ttl = ttl
            self.visibility = visibility
        }
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var updateMask: String?

        public init(updateMask: String? = nil) {
            self.updateMask = updateMask
        }
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var actorId: String?
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ipRestriction: Ory.IPRestriction?
        public var lastUsedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?
        public var name: String?
        public var rateLimitPolicy: Ory.RateLimitPolicy?
        public var revocationDescription: String?
        public var revocationReason: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update.RevocationReason?
        public var scopes: [String]?
        public var status: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update.Status?
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update.Visibility?

        public init(
            actorId: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ipRestriction: Ory.IPRestriction? = nil,
            lastUsedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            rateLimitPolicy: Ory.RateLimitPolicy? = nil,
            revocationDescription: String? = nil,
            revocationReason: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update.RevocationReason? = nil,
            scopes: [String]? = nil,
            status: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update.Status? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibility: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update.Visibility? = nil
        ) {
            self.actorId = actorId
            self.createTime = createTime
            self.expireTime = expireTime
            self.ipRestriction = ipRestriction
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

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var reason: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Revoke.Reason?

        public init(description: String? = nil, reason: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Revoke.Reason? = nil) {
            self.description = description
            self.reason = reason
        }
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rotate: Hashable, Sendable, JSON.Coded {
        public var ipRestriction: Ory.IPRestriction?
        public var metadata: JSON?
        public var name: String?
        public var rateLimitPolicy: Ory.RateLimitPolicy?
        public var scopes: [String]?
        public var visibility: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Rotate.Visibility?

        public init(
            ipRestriction: Ory.IPRestriction? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            rateLimitPolicy: Ory.RateLimitPolicy? = nil,
            scopes: [String]? = nil,
            visibility: OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Rotate.Visibility? = nil
        ) {
            self.ipRestriction = ipRestriction
            self.metadata = metadata
            self.name = name
            self.rateLimitPolicy = rateLimitPolicy
            self.scopes = scopes
            self.visibility = visibility
        }
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Create.Visibility {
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

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Create {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyVisibilityUnspecified
        case keyVisibilitySecret
        case keyVisibilityPublic
        case other(String)
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update.RevocationReason {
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

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update.Status {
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

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update.Visibility {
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

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update {
    public enum RevocationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case revocationReasonUnspecified
        case revocationReasonKeyCompromise
        case revocationReasonAffiliationChanged
        case revocationReasonSuperseded
        case revocationReasonPrivilegeWithdrawn
        case other(String)
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyStatusUnspecified
        case keyStatusActive
        case keyStatusRevoked
        case keyStatusExpired
        case other(String)
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Update {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyVisibilityUnspecified
        case keyVisibilitySecret
        case keyVisibilityPublic
        case other(String)
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Revoke.Reason {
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

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Revoke {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case revocationReasonUnspecified
        case revocationReasonKeyCompromise
        case revocationReasonAffiliationChanged
        case revocationReasonSuperseded
        case revocationReasonPrivilegeWithdrawn
        case other(String)
    }
}

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Rotate.Visibility {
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

extension OryContracts2.V2alpha1.Admin.IssuedApiKeys.Request.Rotate {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyVisibilityUnspecified
        case keyVisibilitySecret
        case keyVisibilityPublic
        case other(String)
    }
}
