public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationFlow: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var requestUrl: String
        public var state: Ory.RegistrationFlow.State
        public var type: String
        public var ui: Ory.UiContainer
        public var active: Ory.RegistrationFlow.Active?
        public var idTokenNonce: String?
        public var identitySchema: String?
        public var oauth2LoginChallenge: String?
        public var oauth2LoginRequest: Ory.OAuth2LoginRequest?
        public var organizationId: String?
        public var returnTo: String?
        public var sessionTokenExchangeCode: String?
        public var transientPayload: JSON?

        @inline(never)
        public init(
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            requestUrl: String,
            state: Ory.RegistrationFlow.State,
            type: String,
            ui: Ory.UiContainer,
            active: Ory.RegistrationFlow.Active? = nil,
            idTokenNonce: String? = nil,
            identitySchema: String? = nil,
            oauth2LoginChallenge: String? = nil,
            oauth2LoginRequest: Ory.OAuth2LoginRequest? = nil,
            organizationId: String? = nil,
            returnTo: String? = nil,
            sessionTokenExchangeCode: String? = nil,
            transientPayload: JSON? = nil
        ) {
            self.expiresAt = expiresAt
            self.id = id
            self.issuedAt = issuedAt
            self.requestUrl = requestUrl
            self.state = state
            self.type = type
            self.ui = ui
            self.active = active
            self.idTokenNonce = idTokenNonce
            self.identitySchema = identitySchema
            self.oauth2LoginChallenge = oauth2LoginChallenge
            self.oauth2LoginRequest = oauth2LoginRequest
            self.organizationId = organizationId
            self.returnTo = returnTo
            self.sessionTokenExchangeCode = sessionTokenExchangeCode
            self.transientPayload = transientPayload
        }
    }
}

extension Ory.RegistrationFlow.Active {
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

extension Ory.RegistrationFlow.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "choose_method": .chooseMethod
            case "sent_email": .sentEmail
            case "passed_challenge": .passedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chooseMethod: "choose_method"
        case .sentEmail: "sent_email"
        case .passedChallenge: "passed_challenge"
        case .other(let value): value
        }
    }
}

extension Ory.RegistrationFlow {
    public enum Active: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Ory.RegistrationFlow {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chooseMethod
        case sentEmail
        case passedChallenge
        case other(String)
    }
}
