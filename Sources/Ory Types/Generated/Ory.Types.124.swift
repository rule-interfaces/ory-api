public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LookupSecretUsage: Hashable, Sendable, JSON.Coded {
        public var remainingCodes: Int64
        public var totalCodes: Int64

        public init(remainingCodes: Int64, totalCodes: Int64) {
            self.remainingCodes = remainingCodes
            self.totalCodes = totalCodes
        }
    }
}
