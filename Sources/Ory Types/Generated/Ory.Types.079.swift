public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPRestriction: Hashable, Sendable, JSON.Coded {
        public var allowedCidrs: [String]?

        public init(allowedCidrs: [String]? = nil) {
            self.allowedCidrs = allowedCidrs
        }
    }
}
