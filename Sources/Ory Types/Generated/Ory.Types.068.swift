public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettingsFlow: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var identity: Ory.Identity
        public var issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var requestUrl: String
        public var state: Ory.SettingsFlow.State
        public var type: String
        public var ui: Ory.UiContainer
        public var active: String?
        public var continueWith: [Ory.ContinueWith]?
        public var organizationId: String?
        public var returnTo: String?
        public var transientPayload: JSON?

        public init(
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            identity: Ory.Identity,
            issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            requestUrl: String,
            state: Ory.SettingsFlow.State,
            type: String,
            ui: Ory.UiContainer,
            active: String? = nil,
            continueWith: [Ory.ContinueWith]? = nil,
            organizationId: String? = nil,
            returnTo: String? = nil,
            transientPayload: JSON? = nil
        ) {
            self.expiresAt = expiresAt
            self.id = id
            self.identity = identity
            self.issuedAt = issuedAt
            self.requestUrl = requestUrl
            self.state = state
            self.type = type
            self.ui = ui
            self.active = active
            self.continueWith = continueWith
            self.organizationId = organizationId
            self.returnTo = returnTo
            self.transientPayload = transientPayload
        }
    }
}

extension Ory.SettingsFlow.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "show_form": .showForm
            case "success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .showForm: "show_form"
        case .success: "success"
        case .other(let value): value
        }
    }
}

extension Ory.SettingsFlow {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case showForm
        case success
        case other(String)
    }
}
