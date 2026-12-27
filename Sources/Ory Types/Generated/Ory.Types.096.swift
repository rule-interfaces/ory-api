public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionAuthenticationMethod: Hashable, Sendable, JSON.Coded {
        public var aal: Ory.SessionAuthenticationMethod.Aal?
        public var channel: String?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var method: Ory.SessionAuthenticationMethod.Method?
        public var organization: String?
        public var provider: String?
        public var upstreamAcr: String?
        public var upstreamAmr: [String]?

        public init(
            aal: Ory.SessionAuthenticationMethod.Aal? = nil,
            channel: String? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            method: Ory.SessionAuthenticationMethod.Method? = nil,
            organization: String? = nil,
            provider: String? = nil,
            upstreamAcr: String? = nil,
            upstreamAmr: [String]? = nil
        ) {
            self.aal = aal
            self.channel = channel
            self.completedAt = completedAt
            self.method = method
            self.organization = organization
            self.provider = provider
            self.upstreamAcr = upstreamAcr
            self.upstreamAmr = upstreamAmr
        }
    }
}

extension Ory.SessionAuthenticationMethod.Aal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aal0": .aal0
            case "aal1": .aal1
            case "aal2": .aal2
            case "aal3": .aal3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aal0: "aal0"
        case .aal1: "aal1"
        case .aal2: "aal2"
        case .aal3: "aal3"
        case .other(let value): value
        }
    }
}

extension Ory.SessionAuthenticationMethod.Method {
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

extension Ory.SessionAuthenticationMethod {
    public enum Aal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aal0
        case aal1
        case aal2
        case aal3
        case other(String)
    }
}

extension Ory.SessionAuthenticationMethod {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
