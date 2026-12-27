public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContinueWithVerificationUi: Hashable, Sendable, JSON.Coded {
        public let action: Ory.ContinueWithVerificationUi.Action
        public var flow: Ory.ContinueWithVerificationUiFlow

        public init(flow: Ory.ContinueWithVerificationUiFlow) {
            self.flow = flow
            self.action = .showVerificationUi
        }

        private init(action: Ory.ContinueWithVerificationUi.Action, flow: Ory.ContinueWithVerificationUiFlow) {
            self.action = action
            self.flow = flow
        }
    }
}

extension Ory.ContinueWithVerificationUi.Action {
    public var description: String { rawValue }
}

extension Ory.ContinueWithVerificationUi {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showVerificationUi = "show_verification_ui"
    }
}
