public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecoveryFlow: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var requestUrl: String
        public var state: Ory.RecoveryFlow.State
        public var type: String
        public var ui: Ory.UiContainer
        public var active: String?
        public var continueWith: [Ory.ContinueWith]?
        public var returnTo: String?
        public var transientPayload: JSON?

        public init(
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            requestUrl: String,
            state: Ory.RecoveryFlow.State,
            type: String,
            ui: Ory.UiContainer,
            active: String? = nil,
            continueWith: [Ory.ContinueWith]? = nil,
            returnTo: String? = nil,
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
            self.continueWith = continueWith
            self.returnTo = returnTo
            self.transientPayload = transientPayload
        }
    }
}

extension Ory.RecoveryFlow.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "choose_method": .chooseMethod
            case "sent_email": .sentEmail
            case "passed_challenge": .passedChallenge
            case "recovery_awaiting_address": .recoveryAwaitingAddress
            case "recovery_awaiting_address_choice": .recoveryAwaitingAddressChoice
            case "recovery_confirming_address": .recoveryConfirmingAddress
            case "recovery_awaiting_code": .recoveryAwaitingCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chooseMethod: "choose_method"
        case .sentEmail: "sent_email"
        case .passedChallenge: "passed_challenge"
        case .recoveryAwaitingAddress: "recovery_awaiting_address"
        case .recoveryAwaitingAddressChoice: "recovery_awaiting_address_choice"
        case .recoveryConfirmingAddress: "recovery_confirming_address"
        case .recoveryAwaitingCode: "recovery_awaiting_code"
        case .other(let value): value
        }
    }
}

extension Ory.RecoveryFlow {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chooseMethod
        case sentEmail
        case passedChallenge
        case recoveryAwaitingAddress
        case recoveryAwaitingAddressChoice
        case recoveryConfirmingAddress
        case recoveryAwaitingCode
        case other(String)
    }
}
