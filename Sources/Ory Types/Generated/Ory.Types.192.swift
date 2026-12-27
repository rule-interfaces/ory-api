import Coder_Macros
public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiNodeInputAttributes: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool
        public var name: String
        public let nodeType: Ory.UiNodeInputAttributes.NodeType
        public var type: Ory.UiNodeInputAttributes.TypeValue
        public var autocomplete: Ory.UiNodeInputAttributes.Autocomplete?
        public var inputmode: Ory.UiNodeInputAttributes.Inputmode?
        public var label: Ory.UiText?
        public var maxlength: Int64?
        public var onclick: String?
        @Named("onclickTrigger")
        public var onclickTrigger: Ory.UiNodeInputAttributes.OnclickTrigger?
        public var onload: String?
        @Named("onloadTrigger")
        public var onloadTrigger: Ory.UiNodeInputAttributes.OnloadTrigger?
        public var options: [Ory.UiNodeInputAttributesOption]?
        public var pattern: String?
        public var required: Bool?
        public var value: JSON?

        public init(
            disabled: Bool,
            name: String,
            type: Ory.UiNodeInputAttributes.TypeValue,
            autocomplete: Ory.UiNodeInputAttributes.Autocomplete? = nil,
            inputmode: Ory.UiNodeInputAttributes.Inputmode? = nil,
            label: Ory.UiText? = nil,
            maxlength: Int64? = nil,
            onclick: String? = nil,
            onclickTrigger: Ory.UiNodeInputAttributes.OnclickTrigger? = nil,
            onload: String? = nil,
            onloadTrigger: Ory.UiNodeInputAttributes.OnloadTrigger? = nil,
            options: [Ory.UiNodeInputAttributesOption]? = nil,
            pattern: String? = nil,
            required: Bool? = nil,
            value: JSON? = nil
        ) {
            self.disabled = disabled
            self.name = name
            self.type = type
            self.autocomplete = autocomplete
            self.inputmode = inputmode
            self.label = label
            self.maxlength = maxlength
            self.onclick = onclick
            self.onclickTrigger = onclickTrigger
            self.onload = onload
            self.onloadTrigger = onloadTrigger
            self.options = options
            self.pattern = pattern
            self.required = required
            self.value = value
            self.nodeType = .input
        }

        private init(
            disabled: Bool,
            name: String,
            nodeType: Ory.UiNodeInputAttributes.NodeType,
            type: Ory.UiNodeInputAttributes.TypeValue,
            autocomplete: Ory.UiNodeInputAttributes.Autocomplete?,
            inputmode: Ory.UiNodeInputAttributes.Inputmode?,
            label: Ory.UiText?,
            maxlength: Int64?,
            onclick: String?,
            onclickTrigger: Ory.UiNodeInputAttributes.OnclickTrigger?,
            onload: String?,
            onloadTrigger: Ory.UiNodeInputAttributes.OnloadTrigger?,
            options: [Ory.UiNodeInputAttributesOption]?,
            pattern: String?,
            required: Bool?,
            value: JSON?
        ) {
            self.disabled = disabled
            self.name = name
            self.nodeType = nodeType
            self.type = type
            self.autocomplete = autocomplete
            self.inputmode = inputmode
            self.label = label
            self.maxlength = maxlength
            self.onclick = onclick
            self.onclickTrigger = onclickTrigger
            self.onload = onload
            self.onloadTrigger = onloadTrigger
            self.options = options
            self.pattern = pattern
            self.required = required
            self.value = value
        }
    }
}

extension Ory.UiNodeInputAttributes.Autocomplete {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "tel": .tel
            case "url": .url
            case "current-password": .currentPassword
            case "new-password": .newPassword
            case "one-time-code": .oneTimeCode
            case "username": .username
            case "username webauthn": .usernameWebauthn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .tel: "tel"
        case .url: "url"
        case .currentPassword: "current-password"
        case .newPassword: "new-password"
        case .oneTimeCode: "one-time-code"
        case .username: "username"
        case .usernameWebauthn: "username webauthn"
        case .other(let value): value
        }
    }
}

extension Ory.UiNodeInputAttributes.Inputmode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "numeric": .numeric
            case "text": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .numeric: "numeric"
        case .text: "text"
        case .other(let value): value
        }
    }
}

extension Ory.UiNodeInputAttributes.NodeType {
    public var description: String { rawValue }
}

extension Ory.UiNodeInputAttributes.OnclickTrigger {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oryWebAuthnRegistration": .oryWebAuthnRegistration
            case "oryWebAuthnLogin": .oryWebAuthnLogin
            case "oryPasskeyLogin": .oryPasskeyLogin
            case "oryPasskeyLoginAutocompleteInit": .oryPasskeyLoginAutocompleteInit
            case "oryPasskeyRegistration": .oryPasskeyRegistration
            case "oryPasskeySettingsRegistration": .oryPasskeySettingsRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oryWebAuthnRegistration: "oryWebAuthnRegistration"
        case .oryWebAuthnLogin: "oryWebAuthnLogin"
        case .oryPasskeyLogin: "oryPasskeyLogin"
        case .oryPasskeyLoginAutocompleteInit: "oryPasskeyLoginAutocompleteInit"
        case .oryPasskeyRegistration: "oryPasskeyRegistration"
        case .oryPasskeySettingsRegistration: "oryPasskeySettingsRegistration"
        case .other(let value): value
        }
    }
}

extension Ory.UiNodeInputAttributes.OnloadTrigger {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oryWebAuthnRegistration": .oryWebAuthnRegistration
            case "oryWebAuthnLogin": .oryWebAuthnLogin
            case "oryPasskeyLogin": .oryPasskeyLogin
            case "oryPasskeyLoginAutocompleteInit": .oryPasskeyLoginAutocompleteInit
            case "oryPasskeyRegistration": .oryPasskeyRegistration
            case "oryPasskeySettingsRegistration": .oryPasskeySettingsRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oryWebAuthnRegistration: "oryWebAuthnRegistration"
        case .oryWebAuthnLogin: "oryWebAuthnLogin"
        case .oryPasskeyLogin: "oryPasskeyLogin"
        case .oryPasskeyLoginAutocompleteInit: "oryPasskeyLoginAutocompleteInit"
        case .oryPasskeyRegistration: "oryPasskeyRegistration"
        case .oryPasskeySettingsRegistration: "oryPasskeySettingsRegistration"
        case .other(let value): value
        }
    }
}

extension Ory.UiNodeInputAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "password": .password
            case "number": .number
            case "checkbox": .checkbox
            case "hidden": .hidden
            case "email": .email
            case "tel": .tel
            case "submit": .submit
            case "button": .button
            case "datetime-local": .datetimeLocal
            case "date": .date
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .password: "password"
        case .number: "number"
        case .checkbox: "checkbox"
        case .hidden: "hidden"
        case .email: "email"
        case .tel: "tel"
        case .submit: "submit"
        case .button: "button"
        case .datetimeLocal: "datetime-local"
        case .date: "date"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension Ory.UiNodeInputAttributes {
    public enum Autocomplete: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case tel
        case url
        case currentPassword
        case newPassword
        case oneTimeCode
        case username
        case usernameWebauthn
        case other(String)
    }
}

extension Ory.UiNodeInputAttributes {
    public enum Inputmode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case numeric
        case text
        case other(String)
    }
}

extension Ory.UiNodeInputAttributes {
    public enum NodeType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case input
    }
}

extension Ory.UiNodeInputAttributes {
    public enum OnclickTrigger: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oryWebAuthnRegistration
        case oryWebAuthnLogin
        case oryPasskeyLogin
        case oryPasskeyLoginAutocompleteInit
        case oryPasskeyRegistration
        case oryPasskeySettingsRegistration
        case other(String)
    }
}

extension Ory.UiNodeInputAttributes {
    public enum OnloadTrigger: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oryWebAuthnRegistration
        case oryWebAuthnLogin
        case oryPasskeyLogin
        case oryPasskeyLoginAutocompleteInit
        case oryPasskeyRegistration
        case oryPasskeySettingsRegistration
        case other(String)
    }
}

extension Ory.UiNodeInputAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case password
        case number
        case checkbox
        case hidden
        case email
        case tel
        case submit
        case button
        case datetimeLocal
        case date
        case url
        case other(String)
    }
}
