public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecoveryCodeForIdentity: Hashable, Sendable, JSON.Coded {
        public var recoveryCode: String
        public var recoveryLink: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(recoveryCode: String, recoveryLink: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.recoveryCode = recoveryCode
            self.recoveryLink = recoveryLink
            self.expiresAt = expiresAt
        }
    }
}
