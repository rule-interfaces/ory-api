public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSettingsFlowWithPasskeyMethod: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var csrfToken: String?
        public var passkeyRemove: String?
        public var passkeySettingsRegister: String?

        public init(method: String, csrfToken: String? = nil, passkeyRemove: String? = nil, passkeySettingsRegister: String? = nil) {
            self.method = method
            self.csrfToken = csrfToken
            self.passkeyRemove = passkeyRemove
            self.passkeySettingsRegister = passkeySettingsRegister
        }
    }
}
