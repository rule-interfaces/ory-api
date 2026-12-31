public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuccessfulNativeRegistration: Hashable, Sendable, JSON.Coded {
        public var continueWith: [Ory.ContinueWith]?
        public var identity: Ory.Identity?
        public var session: Ory.Session?
        public var sessionToken: String?

        @inline(never)
        public init(continueWith: [Ory.ContinueWith]? = nil, identity: Ory.Identity? = nil, session: Ory.Session? = nil, sessionToken: String? = nil) {
            self.continueWith = continueWith
            self.identity = identity
            self.session = session
            self.sessionToken = sessionToken
        }
    }
}
