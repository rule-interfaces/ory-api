public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OplSourcePosition: Hashable, Sendable, JSON.Coded {
        public var column: Int64?
        public var line: Int64?

        public init(column: Int64? = nil, line: Int64? = nil) {
            self.column = column
            self.line = line
        }
    }
}
