public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationFlow: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var state: Ory.VerificationFlow.State
        public var type: String
        public var ui: Ory.UiContainer
        public var active: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var requestUrl: String?
        public var returnTo: String?
        public var transientPayload: JSON?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            state: Ory.VerificationFlow.State,
            type: String,
            ui: Ory.UiContainer,
            active: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestUrl: String? = nil,
            returnTo: String? = nil,
            transientPayload: JSON? = nil
        ) {
            self.id = id
            self.state = state
            self.type = type
            self.ui = ui
            self.active = active
            self.expiresAt = expiresAt
            self.issuedAt = issuedAt
            self.requestUrl = requestUrl
            self.returnTo = returnTo
            self.transientPayload = transientPayload
        }
    }
}

extension Ory.VerificationFlow.State {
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

extension Ory.VerificationFlow {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chooseMethod
        case sentEmail
        case passedChallenge
        case other(String)
    }
}
