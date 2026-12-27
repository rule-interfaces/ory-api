public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentitySchemaContainer: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var schema: JSON
        public var slug: String?

        public init(id: String, schema: JSON, slug: String? = nil) {
            self.id = id
            self.schema = schema
            self.slug = slug
        }
    }
}
