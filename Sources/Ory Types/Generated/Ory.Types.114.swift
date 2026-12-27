public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OplParseError: Hashable, Sendable, JSON.Coded {
        public var end: Ory.OplSourcePosition?
        public var message: String?
        public var start: Ory.OplSourcePosition?

        public init(end: Ory.OplSourcePosition? = nil, message: String? = nil, start: Ory.OplSourcePosition? = nil) {
            self.end = end
            self.message = message
            self.start = start
        }
    }
}
