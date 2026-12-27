public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginFlowTestContext: Hashable, Sendable, JSON.Coded {
        public var providerId: String
        public var debugPayload: Ory.LoginFlowTestDebugPayload?

        public init(providerId: String, debugPayload: Ory.LoginFlowTestDebugPayload? = nil) {
            self.providerId = providerId
            self.debugPayload = debugPayload
        }
    }
}
