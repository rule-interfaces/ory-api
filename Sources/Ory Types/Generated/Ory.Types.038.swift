public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStream: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var eventTypes: [String]?
        public var httpProtocolMajorVersion: Int64?
        public var httpsAuthHeaderName: String?
        public var httpsAuthSecret: String?
        public var httpsAuthType: Ory.EventStream.HttpsAuthType?
        public var httpsEndpoint: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var includeSecurityContext: Bool?
        public var roleArn: String?
        public var status: Ory.EventStream.Status?
        public var topicArn: String?
        public var type: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventTypes: [String]? = nil,
            httpProtocolMajorVersion: Int64? = nil,
            httpsAuthHeaderName: String? = nil,
            httpsAuthSecret: String? = nil,
            httpsAuthType: Ory.EventStream.HttpsAuthType? = nil,
            httpsEndpoint: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            includeSecurityContext: Bool? = nil,
            roleArn: String? = nil,
            status: Ory.EventStream.Status? = nil,
            topicArn: String? = nil,
            type: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.eventTypes = eventTypes
            self.httpProtocolMajorVersion = httpProtocolMajorVersion
            self.httpsAuthHeaderName = httpsAuthHeaderName
            self.httpsAuthSecret = httpsAuthSecret
            self.httpsAuthType = httpsAuthType
            self.httpsEndpoint = httpsEndpoint
            self.id = id
            self.includeSecurityContext = includeSecurityContext
            self.roleArn = roleArn
            self.status = status
            self.topicArn = topicArn
            self.type = type
            self.updatedAt = updatedAt
        }
    }
}

extension Ory.EventStream.HttpsAuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "api_key": .apiKey
            case "bearer": .bearer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .apiKey: "api_key"
        case .bearer: "bearer"
        case .other(let value): value
        }
    }
}

extension Ory.EventStream.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Ory.EventStream {
    public enum HttpsAuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case apiKey
        case bearer
        case other(String)
    }
}

extension Ory.EventStream {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}
