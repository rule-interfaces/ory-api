public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContinueWithRecoveryUi: Hashable, Sendable, JSON.Coded {
        public let action: Ory.ContinueWithRecoveryUi.Action
        public var flow: Ory.ContinueWithRecoveryUiFlow

        public init(flow: Ory.ContinueWithRecoveryUiFlow) {
            self.flow = flow
            self.action = .showRecoveryUi
        }

        private init(action: Ory.ContinueWithRecoveryUi.Action, flow: Ory.ContinueWithRecoveryUiFlow) {
            self.action = action
            self.flow = flow
        }
    }
}

extension Ory.ContinueWithRecoveryUi.Action {
    public var description: String { rawValue }
}

extension Ory.ContinueWithRecoveryUi {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showRecoveryUi = "show_recovery_ui"
    }
}
