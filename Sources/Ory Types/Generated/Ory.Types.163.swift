public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityWithCredentialsWebAuthnConfig: Hashable, Sendable, JSON.Coded {
        public var credentials: [Ory.IdentityCredentialsWebAuthn]?
        public var userHandle: [Int64]?

        public init(credentials: [Ory.IdentityCredentialsWebAuthn]? = nil, userHandle: [Int64]? = nil) {
            self.credentials = credentials
            self.userHandle = userHandle
        }
    }
}
