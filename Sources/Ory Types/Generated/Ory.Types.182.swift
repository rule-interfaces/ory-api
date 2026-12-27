public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginFlowTestSchemaValidationError: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var path: String?

        public init(message: String? = nil, path: String? = nil) {
            self.message = message
            self.path = path
        }
    }
}
