public import JSON

extension Ory {
    public enum ContinueWith: Hashable, Sendable, JSON.Coded {
        indirect case continueWithVerificationUi(Ory.ContinueWithVerificationUi)
        indirect case continueWithSetOrySessionToken(Ory.ContinueWithSetOrySessionToken)
        indirect case continueWithSettingsUi(Ory.ContinueWithSettingsUi)
        indirect case continueWithRecoveryUi(Ory.ContinueWithRecoveryUi)
        indirect case continueWithRedirectBrowserTo(Ory.ContinueWithRedirectBrowserTo)
        indirect case continueWithDeviceAuthnPinEntryUi(Ory.ContinueWithDeviceAuthnPinEntryUi)
        case other(JSON)
    }
}

extension Ory.ContinueWith {
    public static var coder: Ory.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("show_verification_ui") { return .continueWithVerificationUi(try Ory.ContinueWithVerificationUi.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("set_ory_session_token") { return .continueWithSetOrySessionToken(try Ory.ContinueWithSetOrySessionToken.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("show_settings_ui") { return .continueWithSettingsUi(try Ory.ContinueWithSettingsUi.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("show_recovery_ui") { return .continueWithRecoveryUi(try Ory.ContinueWithRecoveryUi.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("redirect_browser_to") { return .continueWithRedirectBrowserTo(try Ory.ContinueWithRedirectBrowserTo.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("show_pin_entry_ui") { return .continueWithDeviceAuthnPinEntryUi(try Ory.ContinueWithDeviceAuthnPinEntryUi.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .continueWithVerificationUi(let value): try Ory.ContinueWithVerificationUi.coder.json(value)
                case .continueWithSetOrySessionToken(let value): try Ory.ContinueWithSetOrySessionToken.coder.json(value)
                case .continueWithSettingsUi(let value): try Ory.ContinueWithSettingsUi.coder.json(value)
                case .continueWithRecoveryUi(let value): try Ory.ContinueWithRecoveryUi.coder.json(value)
                case .continueWithRedirectBrowserTo(let value): try Ory.ContinueWithRedirectBrowserTo.coder.json(value)
                case .continueWithDeviceAuthnPinEntryUi(let value): try Ory.ContinueWithDeviceAuthnPinEntryUi.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
