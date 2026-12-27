public import JSON

extension Ory {
    public enum UpdateRegistrationFlowBody: Hashable, Sendable, JSON.Coded {
        indirect case updateRegistrationFlowWithPasswordMethod(Ory.UpdateRegistrationFlowWithPasswordMethod)
        indirect case updateRegistrationFlowWithOidcMethod(Ory.UpdateRegistrationFlowWithOidcMethod)
        indirect case updateRegistrationFlowWithSamlMethod(Ory.UpdateRegistrationFlowWithSamlMethod)
        indirect case updateRegistrationFlowWithWebAuthnMethod(Ory.UpdateRegistrationFlowWithWebAuthnMethod)
        indirect case updateRegistrationFlowWithCodeMethod(Ory.UpdateRegistrationFlowWithCodeMethod)
        indirect case updateRegistrationFlowWithPasskeyMethod(Ory.UpdateRegistrationFlowWithPasskeyMethod)
        indirect case updateRegistrationFlowWithProfileMethod(Ory.UpdateRegistrationFlowWithProfileMethod)
        case other(JSON)
    }
}

extension Ory.UpdateRegistrationFlowBody {
    public static var coder: Ory.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["method"] == .string("password") {
                    return .updateRegistrationFlowWithPasswordMethod(try Ory.UpdateRegistrationFlowWithPasswordMethod.coder.parse(json: json))
                }
                if json.isObject && json["method"] == .string("oidc") { return .updateRegistrationFlowWithOidcMethod(try Ory.UpdateRegistrationFlowWithOidcMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("saml") { return .updateRegistrationFlowWithSamlMethod(try Ory.UpdateRegistrationFlowWithSamlMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("webauthn") {
                    return .updateRegistrationFlowWithWebAuthnMethod(try Ory.UpdateRegistrationFlowWithWebAuthnMethod.coder.parse(json: json))
                }
                if json.isObject && json["method"] == .string("code") { return .updateRegistrationFlowWithCodeMethod(try Ory.UpdateRegistrationFlowWithCodeMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("passkey") { return .updateRegistrationFlowWithPasskeyMethod(try Ory.UpdateRegistrationFlowWithPasskeyMethod.coder.parse(json: json)) }
                if json.isObject && json["method"] == .string("profile") { return .updateRegistrationFlowWithProfileMethod(try Ory.UpdateRegistrationFlowWithProfileMethod.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .updateRegistrationFlowWithPasswordMethod(let value): try Ory.UpdateRegistrationFlowWithPasswordMethod.coder.json(value)
                case .updateRegistrationFlowWithOidcMethod(let value): try Ory.UpdateRegistrationFlowWithOidcMethod.coder.json(value)
                case .updateRegistrationFlowWithSamlMethod(let value): try Ory.UpdateRegistrationFlowWithSamlMethod.coder.json(value)
                case .updateRegistrationFlowWithWebAuthnMethod(let value): try Ory.UpdateRegistrationFlowWithWebAuthnMethod.coder.json(value)
                case .updateRegistrationFlowWithCodeMethod(let value): try Ory.UpdateRegistrationFlowWithCodeMethod.coder.json(value)
                case .updateRegistrationFlowWithPasskeyMethod(let value): try Ory.UpdateRegistrationFlowWithPasskeyMethod.coder.json(value)
                case .updateRegistrationFlowWithProfileMethod(let value): try Ory.UpdateRegistrationFlowWithProfileMethod.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
