public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relationships: Hashable, Sendable, JSON.Coded {
        public var nextPageToken: String?
        public var relationTuples: [Ory.Relationship]?

        public init(nextPageToken: String? = nil, relationTuples: [Ory.Relationship]? = nil) {
            self.nextPageToken = nextPageToken
            self.relationTuples = relationTuples
        }
    }
}
