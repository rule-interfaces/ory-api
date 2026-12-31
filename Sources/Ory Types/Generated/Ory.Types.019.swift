public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2LogoutRequest: Hashable, Sendable, JSON.Coded {
        public var challenge: String?
        public var client: Ory.OAuth2Client?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var requestUrl: String?
        public var requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var rpInitiated: Bool?
        public var sid: String?
        public var subject: String?

        @inline(never)
        public init(
            challenge: String? = nil,
            client: Ory.OAuth2Client? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestUrl: String? = nil,
            requestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rpInitiated: Bool? = nil,
            sid: String? = nil,
            subject: String? = nil
        ) {
            self.challenge = challenge
            self.client = client
            self.expiresAt = expiresAt
            self.requestUrl = requestUrl
            self.requestedAt = requestedAt
            self.rpInitiated = rpInitiated
            self.sid = sid
            self.subject = subject
        }
    }
}
