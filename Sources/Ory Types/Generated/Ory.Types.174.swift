public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContinueWithDeviceAuthnPinEntryUi: Hashable, Sendable, JSON.Coded {
        public let action: Ory.ContinueWithDeviceAuthnPinEntryUi.Action
        public var data: Ory.ContinueWithDeviceAuthnPinEntryUiData

        public init(data: Ory.ContinueWithDeviceAuthnPinEntryUiData) {
            self.data = data
            self.action = .showPinEntryUi
        }

        private init(action: Ory.ContinueWithDeviceAuthnPinEntryUi.Action, data: Ory.ContinueWithDeviceAuthnPinEntryUiData) {
            self.action = action
            self.data = data
        }
    }
}

extension Ory.ContinueWithDeviceAuthnPinEntryUi.Action {
    public var description: String { rawValue }
}

extension Ory.ContinueWithDeviceAuthnPinEntryUi {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showPinEntryUi = "show_pin_entry_ui"
    }
}
