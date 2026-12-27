public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityCredentials: Hashable, Sendable, JSON.Coded {
        public var config: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var identifiers: [String]?
        public var type: Ory.IdentityCredentials.TypeValue?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: Int64?

        public init(
            config: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            identifiers: [String]? = nil,
            type: Ory.IdentityCredentials.TypeValue? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: Int64? = nil
        ) {
            self.config = config
            self.createdAt = createdAt
            self.identifiers = identifiers
            self.type = type
            self.updatedAt = updatedAt
            self.version = version
        }
    }
}

extension Ory.IdentityCredentials.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "password": .password
            case "oidc": .oidc
            case "totp": .totp
            case "lookup_secret": .lookupSecret
            case "webauthn": .webauthn
            case "code": .code
            case "passkey": .passkey
            case "profile": .profile
            case "saml": .saml
            case "deviceauthn": .deviceauthn
            case "identifier_first": .identifierFirst
            case "link_recovery": .linkRecovery
            case "code_recovery": .codeRecovery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .password: "password"
        case .oidc: "oidc"
        case .totp: "totp"
        case .lookupSecret: "lookup_secret"
        case .webauthn: "webauthn"
        case .code: "code"
        case .passkey: "passkey"
        case .profile: "profile"
        case .saml: "saml"
        case .deviceauthn: "deviceauthn"
        case .identifierFirst: "identifier_first"
        case .linkRecovery: "link_recovery"
        case .codeRecovery: "code_recovery"
        case .other(let value): value
        }
    }
}

extension Ory.IdentityCredentials {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case password
        case oidc
        case totp
        case lookupSecret
        case webauthn
        case code
        case passkey
        case profile
        case saml
        case deviceauthn
        case identifierFirst
        case linkRecovery
        case codeRecovery
        case other(String)
    }
}
