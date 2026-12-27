public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAuthnRelatedOrigins: Hashable, Sendable, JSON.Coded {
        public var origins: [String]

        public init(origins: [String]) {
            self.origins = origins
        }
    }
}
