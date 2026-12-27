public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonWebKeySet: Hashable, Sendable, JSON.Coded {
        public var keys: [Ory.JsonWebKey]?
        @Rest
        public var additional: [String: JSON]

        public init(keys: [Ory.JsonWebKey]? = nil, additional: [String: JSON] = [:]) {
            self.keys = keys
            self.additional = additional
        }
    }
}
