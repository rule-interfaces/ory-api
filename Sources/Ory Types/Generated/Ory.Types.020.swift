public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ConsentSession: Hashable, Sendable, JSON.Coded {
        public var consentRequest: Ory.OAuth2ConsentRequest?
        public var consentRequestId: String?
        public var context: JSON?
        public var grantAccessTokenAudience: [String]?
        public var grantScope: [String]?
        public var handledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var remember: Bool?
        public var rememberFor: Int64?
        public var session: Ory.AcceptOAuth2ConsentRequestSession?

        @inline(never)
        public init(
            consentRequest: Ory.OAuth2ConsentRequest? = nil,
            consentRequestId: String? = nil,
            context: JSON? = nil,
            grantAccessTokenAudience: [String]? = nil,
            grantScope: [String]? = nil,
            handledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            remember: Bool? = nil,
            rememberFor: Int64? = nil,
            session: Ory.AcceptOAuth2ConsentRequestSession? = nil
        ) {
            self.consentRequest = consentRequest
            self.consentRequestId = consentRequestId
            self.context = context
            self.grantAccessTokenAudience = grantAccessTokenAudience
            self.grantScope = grantScope
            self.handledAt = handledAt
            self.remember = remember
            self.rememberFor = rememberFor
            self.session = session
        }
    }
}
