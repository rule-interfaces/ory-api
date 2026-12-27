public import JSON

extension Ory {
    public enum UpdateSettingsFlowBody: Hashable, Sendable, JSON.Coded {
        indirect case updateSettingsFlowWithPasswordMethod(Ory.UpdateSettingsFlowWithPasswordMethod)
        indirect case updateSettingsFlowWithProfileMethod(Ory.UpdateSettingsFlowWithProfileMethod)
        indirect case updateSettingsFlowWithOidcMethod(Ory.UpdateSettingsFlowWithOidcMethod)
        indirect case updateSettingsFlowWithSamlMethod(Ory.UpdateSettingsFlowWithSamlMethod)
        indirect case updateSettingsFlowWithTotpMethod(Ory.UpdateSettingsFlowWithTotpMethod)
        indirect case updateSettingsFlowWithWebAuthnMethod(Ory.UpdateSettingsFlowWithWebAuthnMethod)
        indirect case updateSettingsFlowWithLookupMethod(Ory.UpdateSettingsFlowWithLookupMethod)
        indirect case updateSettingsFlowWithPasskeyMethod(Ory.UpdateSettingsFlowWithPasskeyMethod)
        indirect case updateSettingsFlowWithDeviceAuthnMethod(Ory.UpdateSettingsFlowWithDeviceAuthnMethod)
        case other(JSON)
    }
}

extension Ory.UpdateSettingsFlowBody {
    public static var coder: Ory.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["method"] == .string("password") { return .updateSettingsFlowWithPasswordMethod(try Ory.UpdateSettingsFlowWithPasswordMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("profile") { return .updateSettingsFlowWithProfileMethod(try Ory.UpdateSettingsFlowWithProfileMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("oidc") { return .updateSettingsFlowWithOidcMethod(try Ory.UpdateSettingsFlowWithOidcMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("saml") { return .updateSettingsFlowWithSamlMethod(try Ory.UpdateSettingsFlowWithSamlMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("totp") { return .updateSettingsFlowWithTotpMethod(try Ory.UpdateSettingsFlowWithTotpMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("webauthn") { return .updateSettingsFlowWithWebAuthnMethod(try Ory.UpdateSettingsFlowWithWebAuthnMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("lookup_secret") { return .updateSettingsFlowWithLookupMethod(try Ory.UpdateSettingsFlowWithLookupMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("passkey") { return .updateSettingsFlowWithPasskeyMethod(try Ory.UpdateSettingsFlowWithPasskeyMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("deviceauthn") {
                    return .updateSettingsFlowWithDeviceAuthnMethod(try Ory.UpdateSettingsFlowWithDeviceAuthnMethod.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .updateSettingsFlowWithPasswordMethod(let value): try Ory.UpdateSettingsFlowWithPasswordMethod.coder.json(value)
                case .updateSettingsFlowWithProfileMethod(let value): try Ory.UpdateSettingsFlowWithProfileMethod.coder.json(value)
                case .updateSettingsFlowWithOidcMethod(let value): try Ory.UpdateSettingsFlowWithOidcMethod.coder.json(value)
                case .updateSettingsFlowWithSamlMethod(let value): try Ory.UpdateSettingsFlowWithSamlMethod.coder.json(value)
                case .updateSettingsFlowWithTotpMethod(let value): try Ory.UpdateSettingsFlowWithTotpMethod.coder.json(value)
                case .updateSettingsFlowWithWebAuthnMethod(let value): try Ory.UpdateSettingsFlowWithWebAuthnMethod.coder.json(value)
                case .updateSettingsFlowWithLookupMethod(let value): try Ory.UpdateSettingsFlowWithLookupMethod.coder.json(value)
                case .updateSettingsFlowWithPasskeyMethod(let value): try Ory.UpdateSettingsFlowWithPasskeyMethod.coder.json(value)
                case .updateSettingsFlowWithDeviceAuthnMethod(let value): try Ory.UpdateSettingsFlowWithDeviceAuthnMethod.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
