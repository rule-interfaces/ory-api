public import JSON
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityCredentialsWebAuthnFlags: Hashable, Sendable, JSON.Coded {
        public var backupEligible: Bool?
        public var backupState: Bool?
        public var userPresent: Bool?
        public var userVerified: Bool?

        public init(backupEligible: Bool? = nil, backupState: Bool? = nil, userPresent: Bool? = nil, userVerified: Bool? = nil) {
            self.backupEligible = backupEligible
            self.backupState = backupState
            self.userPresent = userPresent
            self.userVerified = userVerified
        }
    }
}
