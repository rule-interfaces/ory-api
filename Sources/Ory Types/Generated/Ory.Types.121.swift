public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckPermissionResultWithError: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool
        public var error: String?

        public init(allowed: Bool, error: String? = nil) {
            self.allowed = allowed
            self.error = error
        }
    }
}
