public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeriveTokenResponse: Hashable, Sendable, JSON.Coded {
        public var token: Ory.Token?

        public init(token: Ory.Token? = nil) {
            self.token = token
        }
    }
}
