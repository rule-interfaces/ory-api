public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityCredentialsLookupSecretCode: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var usedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(code: String? = nil, usedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.code = code
            self.usedAt = usedAt
        }
    }
}
