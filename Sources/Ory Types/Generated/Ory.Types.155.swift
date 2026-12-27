public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var audiences: [String]?
        public var claims: JSON?
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scopes: [String]?
        public var token: String?

        public init(audiences: [String]? = nil, claims: JSON? = nil, expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, scopes: [String]? = nil, token: String? = nil) {
            self.audiences = audiences
            self.claims = claims
            self.expireTime = expireTime
            self.scopes = scopes
            self.token = token
        }
    }
}
