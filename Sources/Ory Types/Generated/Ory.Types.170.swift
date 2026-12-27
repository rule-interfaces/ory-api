public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContinueWithSetOrySessionToken: Hashable, Sendable, JSON.Coded {
        public let action: Ory.ContinueWithSetOrySessionToken.Action
        public var orySessionToken: String

        public init(orySessionToken: String) {
            self.orySessionToken = orySessionToken
            self.action = .setOrySessionToken
        }

        private init(action: Ory.ContinueWithSetOrySessionToken.Action, orySessionToken: String) {
            self.action = action
            self.orySessionToken = orySessionToken
        }
    }
}

extension Ory.ContinueWithSetOrySessionToken.Action {
    public var description: String { rawValue }
}

extension Ory.ContinueWithSetOrySessionToken {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setOrySessionToken = "set_ory_session_token"
    }
}
