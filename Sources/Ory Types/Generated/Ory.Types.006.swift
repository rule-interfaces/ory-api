public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var recipient: String
        public var sendCount: Int64
        public var status: Ory.Message.Status
        public var subject: String
        public var templateType: Ory.Message.TemplateType
        public var type: Ory.Message.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var channel: String?
        public var dispatches: [Ory.MessageDispatch]?

        public init(
            body: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            recipient: String,
            sendCount: Int64,
            status: Ory.Message.Status,
            subject: String,
            templateType: Ory.Message.TemplateType,
            type: Ory.Message.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            channel: String? = nil,
            dispatches: [Ory.MessageDispatch]? = nil
        ) {
            self.body = body
            self.createdAt = createdAt
            self.id = id
            self.recipient = recipient
            self.sendCount = sendCount
            self.status = status
            self.subject = subject
            self.templateType = templateType
            self.type = type
            self.updatedAt = updatedAt
            self.channel = channel
            self.dispatches = dispatches
        }
    }
}

extension Ory.Message.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "sent": .sent
            case "processing": .processing
            case "abandoned": .abandoned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .sent: "sent"
        case .processing: "processing"
        case .abandoned: "abandoned"
        case .other(let value): value
        }
    }
}

extension Ory.Message.TemplateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "recovery_invalid": .recoveryInvalid
            case "recovery_valid": .recoveryValid
            case "recovery_code_invalid": .recoveryCodeInvalid
            case "recovery_code_valid": .recoveryCodeValid
            case "verification_invalid": .verificationInvalid
            case "verification_valid": .verificationValid
            case "verification_code_invalid": .verificationCodeInvalid
            case "verification_code_valid": .verificationCodeValid
            case "stub": .stub
            case "login_code_valid": .loginCodeValid
            case "registration_code_valid": .registrationCodeValid
            case "verifiable_address_changed": .verifiableAddressChanged
            case "authenticator_key_added": .authenticatorKeyAdded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recoveryInvalid: "recovery_invalid"
        case .recoveryValid: "recovery_valid"
        case .recoveryCodeInvalid: "recovery_code_invalid"
        case .recoveryCodeValid: "recovery_code_valid"
        case .verificationInvalid: "verification_invalid"
        case .verificationValid: "verification_valid"
        case .verificationCodeInvalid: "verification_code_invalid"
        case .verificationCodeValid: "verification_code_valid"
        case .stub: "stub"
        case .loginCodeValid: "login_code_valid"
        case .registrationCodeValid: "registration_code_valid"
        case .verifiableAddressChanged: "verifiable_address_changed"
        case .authenticatorKeyAdded: "authenticator_key_added"
        case .other(let value): value
        }
    }
}

extension Ory.Message.TypeValue {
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

extension Ory.Message {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case sent
        case processing
        case abandoned
        case other(String)
    }
}

extension Ory.Message {
    public enum TemplateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recoveryInvalid
        case recoveryValid
        case recoveryCodeInvalid
        case recoveryCodeValid
        case verificationInvalid
        case verificationValid
        case verificationCodeInvalid
        case verificationCodeValid
        case stub
        case loginCodeValid
        case registrationCodeValid
        case verifiableAddressChanged
        case authenticatorKeyAdded
        case other(String)
    }
}

extension Ory.Message {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case sms
        case other(String)
    }
}
