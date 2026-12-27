public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifiableIdentityAddress: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var value: String
        public var verified: Bool
        public var via: Ory.VerifiableIdentityAddress.Via
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var verifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            status: String,
            value: String,
            verified: Bool,
            via: Ory.VerifiableIdentityAddress.Via,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            verifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.status = status
            self.value = value
            self.verified = verified
            self.via = via
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.verifiedAt = verifiedAt
        }
    }
}

extension Ory.VerifiableIdentityAddress.Via {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "sms": .sms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .sms: "sms"
        case .other(let value): value
        }
    }
}

extension Ory.VerifiableIdentityAddress {
    public enum Via: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case sms
        case other(String)
    }
}
