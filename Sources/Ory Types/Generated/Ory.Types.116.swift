public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectServiceAccountExperience: Hashable, Sendable, JSON.Coded {
        public var config: JSON

        public init(config: JSON) {
            self.config = config
        }
    }
}
