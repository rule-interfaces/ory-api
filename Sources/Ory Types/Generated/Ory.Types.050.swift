public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectCors: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var origins: [String]?

        public init(enabled: Bool? = nil, origins: [String]? = nil) {
            self.enabled = enabled
            self.origins = origins
        }
    }
}
