public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogoutFlow: Hashable, Sendable, JSON.Coded {
        public var logoutToken: String
        public var logoutUrl: String

        public init(logoutToken: String, logoutUrl: String) {
            self.logoutToken = logoutToken
            self.logoutUrl = logoutUrl
        }
    }
}
