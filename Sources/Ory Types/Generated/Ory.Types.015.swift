public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcceptOAuth2ConsentRequestSession: Hashable, Sendable, JSON.Coded {
        public var accessToken: JSON?
        public var idToken: JSON?

        public init(accessToken: JSON? = nil, idToken: JSON? = nil) {
            self.accessToken = accessToken
            self.idToken = idToken
        }
    }
}
