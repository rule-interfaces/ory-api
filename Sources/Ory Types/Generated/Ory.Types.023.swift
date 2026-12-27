public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecoveryLinkForIdentity: Hashable, Sendable, JSON.Coded {
        public var recoveryLink: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(recoveryLink: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.recoveryLink = recoveryLink
            self.expiresAt = expiresAt
        }
    }
}
