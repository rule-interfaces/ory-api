public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManageSessionsResponse: Hashable, Sendable, JSON.Coded {
        public var more: Bool?
        public var processed: Int64?

        public init(more: Bool? = nil, processed: Int64? = nil) {
            self.more = more
            self.processed = processed
        }
    }
}
