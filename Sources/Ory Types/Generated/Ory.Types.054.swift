public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckPermissionResult: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool

        public init(allowed: Bool) {
            self.allowed = allowed
        }
    }
}
