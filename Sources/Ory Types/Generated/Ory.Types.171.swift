public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContinueWithSettingsUi: Hashable, Sendable, JSON.Coded {
        public let action: Ory.ContinueWithSettingsUi.Action
        public var flow: Ory.ContinueWithSettingsUiFlow

        public init(flow: Ory.ContinueWithSettingsUiFlow) {
            self.flow = flow
            self.action = .showSettingsUi
        }

        private init(action: Ory.ContinueWithSettingsUi.Action, flow: Ory.ContinueWithSettingsUiFlow) {
            self.action = action
            self.flow = flow
        }
    }
}

extension Ory.ContinueWithSettingsUi.Action {
    public var description: String { rawValue }
}

extension Ory.ContinueWithSettingsUi {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showSettingsUi = "show_settings_ui"
    }
}
