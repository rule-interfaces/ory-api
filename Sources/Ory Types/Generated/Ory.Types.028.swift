public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginFlow: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var requestUrl: String
        public var state: Ory.LoginFlow.State
        public var type: String
        public var ui: Ory.UiContainer
        public var active: Ory.LoginFlow.Active?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var idTokenNonce: String?
        public var identitySchema: String?
        public var oauth2LoginChallenge: String?
        public var oauth2LoginRequest: Ory.OAuth2LoginRequest?
        public var organizationId: String?
        public var refresh: Bool?
        public var requestedAal: Ory.LoginFlow.RequestedAal?
        public var returnTo: String?
        public var sessionTokenExchangeCode: String?
        public var testContext: Ory.LoginFlowTestContext?
        public var transientPayload: JSON?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            requestUrl: String,
            state: Ory.LoginFlow.State,
            type: String,
            ui: Ory.UiContainer,
            active: Ory.LoginFlow.Active? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            idTokenNonce: String? = nil,
            identitySchema: String? = nil,
            oauth2LoginChallenge: String? = nil,
            oauth2LoginRequest: Ory.OAuth2LoginRequest? = nil,
            organizationId: String? = nil,
            refresh: Bool? = nil,
            requestedAal: Ory.LoginFlow.RequestedAal? = nil,
            returnTo: String? = nil,
            sessionTokenExchangeCode: String? = nil,
            testContext: Ory.LoginFlowTestContext? = nil,
            transientPayload: JSON? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.expiresAt = expiresAt
            self.id = id
            self.issuedAt = issuedAt
            self.requestUrl = requestUrl
            self.state = state
            self.type = type
            self.ui = ui
            self.active = active
            self.createdAt = createdAt
            self.idTokenNonce = idTokenNonce
            self.identitySchema = identitySchema
            self.oauth2LoginChallenge = oauth2LoginChallenge
            self.oauth2LoginRequest = oauth2LoginRequest
            self.organizationId = organizationId
            self.refresh = refresh
            self.requestedAal = requestedAal
            self.returnTo = returnTo
            self.sessionTokenExchangeCode = sessionTokenExchangeCode
            self.testContext = testContext
            self.transientPayload = transientPayload
            self.updatedAt = updatedAt
        }
    }
}

extension Ory.LoginFlow.Active {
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

extension Ory.LoginFlow.RequestedAal {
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

extension Ory.LoginFlow.State {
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

extension Ory.LoginFlow {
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

extension Ory.LoginFlow {
    public enum RequestedAal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aal0
        case aal1
        case aal2
        case aal3
        case other(String)
    }
}

extension Ory.LoginFlow {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chooseMethod
        case sentEmail
        case passedChallenge
        case other(String)
    }
}
