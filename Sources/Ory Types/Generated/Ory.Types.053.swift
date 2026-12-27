public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchCheckPermissionResult: Hashable, Sendable, JSON.Coded {
        public var results: [Ory.CheckPermissionResultWithError]

        public init(results: [Ory.CheckPermissionResultWithError]) {
            self.results = results
        }
    }
}
