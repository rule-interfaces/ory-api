public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRegistrationFlowWithProfileMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var traits: JSON
        public var csrfToken: String?
        public var screen: Ory.UpdateRegistrationFlowWithProfileMethod.Screen?
        public var transientPayload: JSON?

        public init(method: String, traits: JSON, csrfToken: String? = nil, screen: Ory.UpdateRegistrationFlowWithProfileMethod.Screen? = nil, transientPayload: JSON? = nil) {
            self.method = method
            self.traits = traits
            self.csrfToken = csrfToken
            self.screen = screen
            self.transientPayload = transientPayload
        }
    }
}

extension Ory.UpdateRegistrationFlowWithProfileMethod.Screen {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credential-selection": .credentialSelection
            case "previous": .previous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credentialSelection: "credential-selection"
        case .previous: "previous"
        case .other(let value): value
        }
    }
}

extension Ory.UpdateRegistrationFlowWithProfileMethod {
    public enum Screen: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credentialSelection
        case previous
        case other(String)
    }
}
