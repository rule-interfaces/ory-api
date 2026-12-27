public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OplValidateResult: Hashable, Sendable, JSON.Coded {
        public var errors: [Ory.OplParseError]?

        public init(errors: [Ory.OplParseError]? = nil) {
            self.errors = errors
        }
    }
}
