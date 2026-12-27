public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginFlowTestStepError: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var reason: String?
        public var step: String?

        public init(message: String? = nil, reason: String? = nil, step: String? = nil) {
            self.message = message
            self.reason = reason
            self.step = step
        }
    }
}
