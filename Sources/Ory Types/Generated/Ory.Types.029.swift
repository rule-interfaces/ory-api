public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedOAuth2JwtGrantIssuer: Hashable, Sendable, JSON.Coded {
        public var allowAnySubject: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var issuer: String?
        public var publicKey: Ory.TrustedOAuth2JwtGrantJsonWebKey?
        public var scope: [String]?
        public var subject: String?

        public init(
            allowAnySubject: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            issuer: String? = nil,
            publicKey: Ory.TrustedOAuth2JwtGrantJsonWebKey? = nil,
            scope: [String]? = nil,
            subject: String? = nil
        ) {
            self.allowAnySubject = allowAnySubject
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
            self.issuer = issuer
            self.publicKey = publicKey
            self.scope = scope
            self.subject = subject
        }
    }
}
