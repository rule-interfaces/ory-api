public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyApiKeyResponse: Hashable, Sendable, JSON.Coded {
        public var actorId: String?
        public var audiences: [String]?
        public var errorCode: Ory.VerifyApiKeyResponse.ErrorCode?
        public var errorMessage: String?
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isValid: Bool?
        public var issuer: String?
        public var keyId: String?
        public var metadata: JSON?
        public var rateLimitPolicy: Ory.RateLimitPolicy?
        public var rateLimitRemaining: Coder::Coder.Text<Int64>?
        public var rateLimitResetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scopes: [String]?
        public var status: Ory.VerifyApiKeyResponse.Status?
        public var visibility: Ory.VerifyApiKeyResponse.Visibility?

        public init(
            actorId: String? = nil,
            audiences: [String]? = nil,
            errorCode: Ory.VerifyApiKeyResponse.ErrorCode? = nil,
            errorMessage: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isValid: Bool? = nil,
            issuer: String? = nil,
            keyId: String? = nil,
            metadata: JSON? = nil,
            rateLimitPolicy: Ory.RateLimitPolicy? = nil,
            rateLimitRemaining: Coder::Coder.Text<Int64>? = nil,
            rateLimitResetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scopes: [String]? = nil,
            status: Ory.VerifyApiKeyResponse.Status? = nil,
            visibility: Ory.VerifyApiKeyResponse.Visibility? = nil
        ) {
            self.actorId = actorId
            self.audiences = audiences
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.expireTime = expireTime
            self.isValid = isValid
            self.issuer = issuer
            self.keyId = keyId
            self.metadata = metadata
            self.rateLimitPolicy = rateLimitPolicy
            self.rateLimitRemaining = rateLimitRemaining
            self.rateLimitResetTime = rateLimitResetTime
            self.scopes = scopes
            self.status = status
            self.visibility = visibility
        }
    }
}

extension Ory.VerifyApiKeyResponse.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERIFICATION_ERROR_UNSPECIFIED": .verificationErrorUnspecified
            case "VERIFICATION_ERROR_INVALID_FORMAT": .verificationErrorInvalidFormat
            case "VERIFICATION_ERROR_EXPIRED": .verificationErrorExpired
            case "VERIFICATION_ERROR_REVOKED": .verificationErrorRevoked
            case "VERIFICATION_ERROR_NOT_FOUND": .verificationErrorNotFound
            case "VERIFICATION_ERROR_SIGNATURE_INVALID": .verificationErrorSignatureInvalid
            case "VERIFICATION_ERROR_INTERNAL": .verificationErrorInternal
            case "VERIFICATION_ERROR_IP_NOT_ALLOWED": .verificationErrorIpNotAllowed
            case "VERIFICATION_ERROR_RATE_LIMITED": .verificationErrorRateLimited
            case "VERIFICATION_ERROR_AUDIENCE_MISMATCH": .verificationErrorAudienceMismatch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verificationErrorUnspecified: "VERIFICATION_ERROR_UNSPECIFIED"
        case .verificationErrorInvalidFormat: "VERIFICATION_ERROR_INVALID_FORMAT"
        case .verificationErrorExpired: "VERIFICATION_ERROR_EXPIRED"
        case .verificationErrorRevoked: "VERIFICATION_ERROR_REVOKED"
        case .verificationErrorNotFound: "VERIFICATION_ERROR_NOT_FOUND"
        case .verificationErrorSignatureInvalid: "VERIFICATION_ERROR_SIGNATURE_INVALID"
        case .verificationErrorInternal: "VERIFICATION_ERROR_INTERNAL"
        case .verificationErrorIpNotAllowed: "VERIFICATION_ERROR_IP_NOT_ALLOWED"
        case .verificationErrorRateLimited: "VERIFICATION_ERROR_RATE_LIMITED"
        case .verificationErrorAudienceMismatch: "VERIFICATION_ERROR_AUDIENCE_MISMATCH"
        case .other(let value): value
        }
    }
}

extension Ory.VerifyApiKeyResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEY_STATUS_UNSPECIFIED": .keyStatusUnspecified
            case "KEY_STATUS_ACTIVE": .keyStatusActive
            case "KEY_STATUS_REVOKED": .keyStatusRevoked
            case "KEY_STATUS_EXPIRED": .keyStatusExpired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keyStatusUnspecified: "KEY_STATUS_UNSPECIFIED"
        case .keyStatusActive: "KEY_STATUS_ACTIVE"
        case .keyStatusRevoked: "KEY_STATUS_REVOKED"
        case .keyStatusExpired: "KEY_STATUS_EXPIRED"
        case .other(let value): value
        }
    }
}

extension Ory.VerifyApiKeyResponse.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEY_VISIBILITY_UNSPECIFIED": .keyVisibilityUnspecified
            case "KEY_VISIBILITY_SECRET": .keyVisibilitySecret
            case "KEY_VISIBILITY_PUBLIC": .keyVisibilityPublic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keyVisibilityUnspecified: "KEY_VISIBILITY_UNSPECIFIED"
        case .keyVisibilitySecret: "KEY_VISIBILITY_SECRET"
        case .keyVisibilityPublic: "KEY_VISIBILITY_PUBLIC"
        case .other(let value): value
        }
    }
}

extension Ory.VerifyApiKeyResponse {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationErrorUnspecified
        case verificationErrorInvalidFormat
        case verificationErrorExpired
        case verificationErrorRevoked
        case verificationErrorNotFound
        case verificationErrorSignatureInvalid
        case verificationErrorInternal
        case verificationErrorIpNotAllowed
        case verificationErrorRateLimited
        case verificationErrorAudienceMismatch
        case other(String)
    }
}

extension Ory.VerifyApiKeyResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyStatusUnspecified
        case keyStatusActive
        case keyStatusRevoked
        case keyStatusExpired
        case other(String)
    }
}

extension Ory.VerifyApiKeyResponse {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyVisibilityUnspecified
        case keyVisibilitySecret
        case keyVisibilityPublic
        case other(String)
    }
}
