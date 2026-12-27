public import JSON

extension Ory {
    public enum UpdateLoginFlowBody: Hashable, Sendable, JSON.Coded {
        indirect case updateLoginFlowWithPasswordMethod(Ory.UpdateLoginFlowWithPasswordMethod)
        indirect case updateLoginFlowWithOidcMethod(Ory.UpdateLoginFlowWithOidcMethod)
        indirect case updateLoginFlowWithSamlMethod(Ory.UpdateLoginFlowWithSamlMethod)
        indirect case updateLoginFlowWithTotpMethod(Ory.UpdateLoginFlowWithTotpMethod)
        indirect case updateLoginFlowWithWebAuthnMethod(Ory.UpdateLoginFlowWithWebAuthnMethod)
        indirect case updateLoginFlowWithDeviceAuthnMethod(Ory.UpdateLoginFlowWithDeviceAuthnMethod)
        indirect case updateLoginFlowWithLookupSecretMethod(Ory.UpdateLoginFlowWithLookupSecretMethod)
        indirect case updateLoginFlowWithCodeMethod(Ory.UpdateLoginFlowWithCodeMethod)
        indirect case updateLoginFlowWithPasskeyMethod(Ory.UpdateLoginFlowWithPasskeyMethod)
        indirect case updateLoginFlowWithIdentifierFirstMethod(Ory.UpdateLoginFlowWithIdentifierFirstMethod)
        case other(JSON)
    }
}

extension Ory.UpdateLoginFlowBody {
    public static var coder: Ory.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["method"] == .string("password") { return .updateLoginFlowWithPasswordMethod(try Ory.UpdateLoginFlowWithPasswordMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("deviceauthn") { return .updateLoginFlowWithDeviceAuthnMethod(try Ory.UpdateLoginFlowWithDeviceAuthnMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("oidc") { return .updateLoginFlowWithOidcMethod(try Ory.UpdateLoginFlowWithOidcMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("saml") { return .updateLoginFlowWithSamlMethod(try Ory.UpdateLoginFlowWithSamlMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("totp") { return .updateLoginFlowWithTotpMethod(try Ory.UpdateLoginFlowWithTotpMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("webauthn") { return .updateLoginFlowWithWebAuthnMethod(try Ory.UpdateLoginFlowWithWebAuthnMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("lookup_secret") { return .updateLoginFlowWithLookupSecretMethod(try Ory.UpdateLoginFlowWithLookupSecretMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("code") { return .updateLoginFlowWithCodeMethod(try Ory.UpdateLoginFlowWithCodeMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("identifier_first") {
                    return .updateLoginFlowWithIdentifierFirstMethod(try Ory.UpdateLoginFlowWithIdentifierFirstMethod.coder.parse(json: json))
                }
                if json.isObject && json["method"] == .string("passkey") { return .updateLoginFlowWithPasskeyMethod(try Ory.UpdateLoginFlowWithPasskeyMethod.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .updateLoginFlowWithPasswordMethod(let value): try Ory.UpdateLoginFlowWithPasswordMethod.coder.json(value)
                case .updateLoginFlowWithOidcMethod(let value): try Ory.UpdateLoginFlowWithOidcMethod.coder.json(value)
                case .updateLoginFlowWithSamlMethod(let value): try Ory.UpdateLoginFlowWithSamlMethod.coder.json(value)
                case .updateLoginFlowWithTotpMethod(let value): try Ory.UpdateLoginFlowWithTotpMethod.coder.json(value)
                case .updateLoginFlowWithWebAuthnMethod(let value): try Ory.UpdateLoginFlowWithWebAuthnMethod.coder.json(value)
                case .updateLoginFlowWithDeviceAuthnMethod(let value): try Ory.UpdateLoginFlowWithDeviceAuthnMethod.coder.json(value)
                case .updateLoginFlowWithLookupSecretMethod(let value): try Ory.UpdateLoginFlowWithLookupSecretMethod.coder.json(value)
                case .updateLoginFlowWithCodeMethod(let value): try Ory.UpdateLoginFlowWithCodeMethod.coder.json(value)
                case .updateLoginFlowWithPasskeyMethod(let value): try Ory.UpdateLoginFlowWithPasskeyMethod.coder.json(value)
                case .updateLoginFlowWithIdentifierFirstMethod(let value): try Ory.UpdateLoginFlowWithIdentifierFirstMethod.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
