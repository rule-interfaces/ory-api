public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckOplSyntaxResult: Hashable, Sendable, JSON.Coded {
        public var errors: [Ory.ParseError]?

        public init(errors: [Ory.ParseError]? = nil) {
            self.errors = errors
        }
    }
}
