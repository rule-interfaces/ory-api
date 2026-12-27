public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchCreateImportedApiKeysResponse: Hashable, Sendable, JSON.Coded {
        public var failureCount: Int32?
        public var results: [Ory.BatchCreateImportedApiKeysResult]?
        public var successCount: Int32?

        public init(failureCount: Int32? = nil, results: [Ory.BatchCreateImportedApiKeysResult]? = nil, successCount: Int32? = nil) {
            self.failureCount = failureCount
            self.results = results
            self.successCount = successCount
        }
    }
}
