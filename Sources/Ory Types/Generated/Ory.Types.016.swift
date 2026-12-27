public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2RedirectTo: Hashable, Sendable, JSON.Coded {
        public var redirectTo: String

        public init(redirectTo: String) {
            self.redirectTo = redirectTo
        }
    }
}
