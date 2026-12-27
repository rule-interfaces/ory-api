public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiNode: Hashable, Sendable, JSON.Coded {
        public var attributes: Ory.UiNodeAttributes
        public var group: Ory.UiNode.Group
        public var messages: [Ory.UiText]
        public var meta: Ory.UiNodeMeta
        public var type: Ory.UiNode.TypeValue

        public init(attributes: Ory.UiNodeAttributes, group: Ory.UiNode.Group, messages: [Ory.UiText], meta: Ory.UiNodeMeta, type: Ory.UiNode.TypeValue) {
            self.attributes = attributes
            self.group = group
            self.messages = messages
            self.meta = meta
            self.type = type
        }
    }
}

extension Ory.UiNode.Group {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "password": .password
            case "oidc": .oidc
            case "profile": .profile
            case "link": .link
            case "code": .code
            case "totp": .totp
            case "lookup_secret": .lookupSecret
            case "webauthn": .webauthn
            case "passkey": .passkey
            case "identifier_first": .identifierFirst
            case "captcha": .captcha
            case "saml": .saml
            case "deviceauthn": .deviceauthn
            case "oauth2_consent": .oauth2Consent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .password: "password"
        case .oidc: "oidc"
        case .profile: "profile"
        case .link: "link"
        case .code: "code"
        case .totp: "totp"
        case .lookupSecret: "lookup_secret"
        case .webauthn: "webauthn"
        case .passkey: "passkey"
        case .identifierFirst: "identifier_first"
        case .captcha: "captcha"
        case .saml: "saml"
        case .deviceauthn: "deviceauthn"
        case .oauth2Consent: "oauth2_consent"
        case .other(let value): value
        }
    }
}

extension Ory.UiNode.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "input": .input
            case "img": .img
            case "a": .a
            case "script": .script
            case "div": .div
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .input: "input"
        case .img: "img"
        case .a: "a"
        case .script: "script"
        case .div: "div"
        case .other(let value): value
        }
    }
}

extension Ory.UiNode {
    public enum Group: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case password
        case oidc
        case profile
        case link
        case code
        case totp
        case lookupSecret
        case webauthn
        case passkey
        case identifierFirst
        case captcha
        case saml
        case deviceauthn
        case oauth2Consent
        case other(String)
    }
}

extension Ory.UiNode {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case input
        case img
        case a
        case script
        case div
        case other(String)
    }
}
