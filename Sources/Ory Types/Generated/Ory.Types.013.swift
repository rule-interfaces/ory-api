public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchPatchIdentitiesResponse: Hashable, Sendable, JSON.Coded {
        public var identities: [Ory.IdentityPatchResponse]?

        public init(identities: [Ory.IdentityPatchResponse]? = nil) {
            self.identities = identities
        }
    }
}
