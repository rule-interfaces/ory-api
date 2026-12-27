public import Coder
public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitPolicy: Hashable, Sendable, JSON.Coded {
        public var quota: Coder::Coder.Text<Int64>?
        public var unit: String?
        public var window: String?

        public init(quota: Coder::Coder.Text<Int64>? = nil, unit: String? = nil, window: String? = nil) {
            self.quota = quota
            self.unit = unit
            self.window = window
        }
    }
}
