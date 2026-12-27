public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Session: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var active: Bool?
        public var authenticatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var authenticationMethods: [Ory.SessionAuthenticationMethod]?
        public var authenticatorAssuranceLevel: Ory.Session.AuthenticatorAssuranceLevel?
        public var devices: [Ory.SessionDevice]?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var identity: Ory.Identity?
        public var issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tokenized: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            active: Bool? = nil,
            authenticatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            authenticationMethods: [Ory.SessionAuthenticationMethod]? = nil,
            authenticatorAssuranceLevel: Ory.Session.AuthenticatorAssuranceLevel? = nil,
            devices: [Ory.SessionDevice]? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            identity: Ory.Identity? = nil,
            issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tokenized: String? = nil
        ) {
            self.id = id
            self.active = active
            self.authenticatedAt = authenticatedAt
            self.authenticationMethods = authenticationMethods
            self.authenticatorAssuranceLevel = authenticatorAssuranceLevel
            self.devices = devices
            self.expiresAt = expiresAt
            self.identity = identity
            self.issuedAt = issuedAt
            self.tokenized = tokenized
        }
    }
}

extension Ory.Session.AuthenticatorAssuranceLevel {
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

extension Ory.Session {
    public enum AuthenticatorAssuranceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aal0
        case aal1
        case aal2
        case aal3
        case other(String)
    }
}
