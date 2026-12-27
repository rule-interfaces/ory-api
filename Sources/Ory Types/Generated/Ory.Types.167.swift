import Coder_Macros
public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourcePosition: Hashable, Sendable, JSON.Coded {
        @Named("Line")
        public var line: Int64?
        public var column: Int64?

        public init(line: Int64? = nil, column: Int64? = nil) {
            self.line = line
            self.column = column
        }
    }
}
