public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityCredentialsWebAuthnAuthenticator: Hashable, Sendable, JSON.Coded {
        public var aaguid: [Int64]?
        public var cloneWarning: Bool?
        public var signCount: UInt32?

        public init(aaguid: [Int64]? = nil, cloneWarning: Bool? = nil, signCount: UInt32? = nil) {
            self.aaguid = aaguid
            self.cloneWarning = cloneWarning
            self.signCount = signCount
        }
    }
}
