public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relationship: Hashable, Sendable, JSON.Coded {
        public var namespace: String
        public var object: String
        public var relation: String
        public var subjectId: String?
        public var subjectSet: Ory.SubjectSet?

        public init(namespace: String, object: String, relation: String, subjectId: String? = nil, subjectSet: Ory.SubjectSet? = nil) {
            self.namespace = namespace
            self.object = object
            self.relation = relation
            self.subjectId = subjectId
            self.subjectSet = subjectSet
        }
    }
}
