public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts2.V2alpha1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func selfRevoke(_ request: OryContracts2.V2alpha1.ApiKeys.Request.SelfRevoke) async throws(Ory.Failure) -> JSON
        }
    }
}

extension OryContracts2.V2alpha1.ApiKeys: HTTP.Interface {}

extension OryContracts2.V2alpha1.ApiKeys.SelfRevoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2alpha1/apiKeys:selfRevoke"
        HTTP.Body.json(OryContracts2.V2alpha1.ApiKeys.Request.SelfRevoke.self)
    }
}

extension OryContracts2.V2alpha1.ApiKeys {
    public enum Request {}
}

extension OryContracts2.V2alpha1.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfRevoke: Hashable, Sendable, JSON.Coded {
        public var credential: String?
        public var reason: OryContracts2.V2alpha1.ApiKeys.Request.SelfRevoke.Reason?

        public init(credential: String? = nil, reason: OryContracts2.V2alpha1.ApiKeys.Request.SelfRevoke.Reason? = nil) {
            self.credential = credential
            self.reason = reason
        }
    }
}

extension OryContracts2.V2alpha1.ApiKeys.Request.SelfRevoke.Reason {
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

extension OryContracts2.V2alpha1.ApiKeys.Request.SelfRevoke {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case revocationReasonUnspecified
        case revocationReasonKeyCompromise
        case revocationReasonAffiliationChanged
        case revocationReasonSuperseded
        case revocationReasonPrivilegeWithdrawn
        case other(String)
    }
}
