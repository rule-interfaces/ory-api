public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuccessfulNativeLogin: Hashable, Sendable, JSON.Coded {
        public var session: Ory.Session
        public var continueWith: [Ory.ContinueWith]?
        public var lookupSecret: Ory.LookupSecretUsage?
        public var sessionToken: String?

        public init(session: Ory.Session, continueWith: [Ory.ContinueWith]? = nil, lookupSecret: Ory.LookupSecretUsage? = nil, sessionToken: String? = nil) {
            self.session = session
            self.continueWith = continueWith
            self.lookupSecret = lookupSecret
            self.sessionToken = sessionToken
        }
    }
}
