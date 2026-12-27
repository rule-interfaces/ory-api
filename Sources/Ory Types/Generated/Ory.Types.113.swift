public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParseError: Hashable, Sendable, JSON.Coded {
        public var end: Ory.SourcePosition?
        public var message: String?
        public var start: Ory.SourcePosition?

        public init(end: Ory.SourcePosition? = nil, message: String? = nil, start: Ory.SourcePosition? = nil) {
            self.end = end
            self.message = message
            self.start = start
        }
    }
}
