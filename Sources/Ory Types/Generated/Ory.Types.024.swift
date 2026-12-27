public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubjectSet: Hashable, Sendable, JSON.Coded {
        public var namespace: String
        public var object: String
        public var relation: String

        public init(namespace: String, object: String, relation: String) {
            self.namespace = namespace
            self.object = object
            self.relation = relation
        }
    }
}
