public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eventstreams: Eventstreams.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(Ory.Failure) -> Ory.ListEventStreams
            func create(projectId: String, _ request: OryContracts2.Projects.Eventstreams.Request.Create) async throws(Ory.Failure) -> Ory.EventStream
            func replace(projectId: String, eventStreamId: String, _ request: OryContracts2.Projects.Eventstreams.Request.Replace) async throws(Ory.Failure) -> Ory.EventStream
            func delete(projectId: String, eventStreamId: String) async throws(Ory.Failure)
        }
    }
}

extension OryContracts2.Projects.Eventstreams: HTTP.Interface {}

extension OryContracts2.Projects.Eventstreams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects"
        \.projectId
        "eventstreams"
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Eventstreams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "projects"
        \.projectId
        "eventstreams"
        HTTP.Body.json(OryContracts2.Projects.Eventstreams.Request.Create.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Eventstreams.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "projects"
        \.projectId
        "eventstreams"
        \.eventStreamId
        HTTP.Body.json(OryContracts2.Projects.Eventstreams.Request.Replace.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Eventstreams.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "projects"
        \.projectId
        "eventstreams"
        \.eventStreamId
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Eventstreams {
    public enum Request {}
}

extension OryContracts2.Projects.Eventstreams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: OryContracts2.Projects.Eventstreams.Request.Create.TypeValue
        public var eventTypes: [String]?
        public var httpsAuthHeaderName: String?
        public var httpsAuthSecret: String?
        public var httpsAuthType: OryContracts2.Projects.Eventstreams.Request.Create.HttpsAuthType?
        public var httpsEndpoint: String?
        public var includeSecurityContext: Bool?
        public var roleArn: String?
        public var status: OryContracts2.Projects.Eventstreams.Request.Create.Status?
        public var topicArn: String?

        public init(
            type: OryContracts2.Projects.Eventstreams.Request.Create.TypeValue,
            eventTypes: [String]? = nil,
            httpsAuthHeaderName: String? = nil,
            httpsAuthSecret: String? = nil,
            httpsAuthType: OryContracts2.Projects.Eventstreams.Request.Create.HttpsAuthType? = nil,
            httpsEndpoint: String? = nil,
            includeSecurityContext: Bool? = nil,
            roleArn: String? = nil,
            status: OryContracts2.Projects.Eventstreams.Request.Create.Status? = nil,
            topicArn: String? = nil
        ) {
            self.type = type
            self.eventTypes = eventTypes
            self.httpsAuthHeaderName = httpsAuthHeaderName
            self.httpsAuthSecret = httpsAuthSecret
            self.httpsAuthType = httpsAuthType
            self.httpsEndpoint = httpsEndpoint
            self.includeSecurityContext = includeSecurityContext
            self.roleArn = roleArn
            self.status = status
            self.topicArn = topicArn
        }
    }
}

extension OryContracts2.Projects.Eventstreams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var eventTypes: [String]?
        public var httpsAuthHeaderName: String?
        public var httpsAuthSecret: String?
        public var httpsAuthType: OryContracts2.Projects.Eventstreams.Request.Replace.HttpsAuthType?
        public var httpsEndpoint: String?
        public var includeSecurityContext: Bool?
        public var roleArn: String?
        public var status: OryContracts2.Projects.Eventstreams.Request.Replace.Status?
        public var topicArn: String?
        public var type: OryContracts2.Projects.Eventstreams.Request.Replace.TypeValue?

        public init(
            eventTypes: [String]? = nil,
            httpsAuthHeaderName: String? = nil,
            httpsAuthSecret: String? = nil,
            httpsAuthType: OryContracts2.Projects.Eventstreams.Request.Replace.HttpsAuthType? = nil,
            httpsEndpoint: String? = nil,
            includeSecurityContext: Bool? = nil,
            roleArn: String? = nil,
            status: OryContracts2.Projects.Eventstreams.Request.Replace.Status? = nil,
            topicArn: String? = nil,
            type: OryContracts2.Projects.Eventstreams.Request.Replace.TypeValue? = nil
        ) {
            self.eventTypes = eventTypes
            self.httpsAuthHeaderName = httpsAuthHeaderName
            self.httpsAuthSecret = httpsAuthSecret
            self.httpsAuthType = httpsAuthType
            self.httpsEndpoint = httpsEndpoint
            self.includeSecurityContext = includeSecurityContext
            self.roleArn = roleArn
            self.status = status
            self.topicArn = topicArn
            self.type = type
        }
    }
}

extension OryContracts2.Projects.Eventstreams.Request.Create.HttpsAuthType {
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

extension OryContracts2.Projects.Eventstreams.Request.Create.Status {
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

extension OryContracts2.Projects.Eventstreams.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sns": .sns
            case "https": .https
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sns: "sns"
        case .https: "https"
        case .other(let value): value
        }
    }
}

extension OryContracts2.Projects.Eventstreams.Request.Create {
    public enum HttpsAuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case apiKey
        case bearer
        case other(String)
    }
}

extension OryContracts2.Projects.Eventstreams.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}

extension OryContracts2.Projects.Eventstreams.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sns
        case https
        case other(String)
    }
}

extension OryContracts2.Projects.Eventstreams.Request.Replace.HttpsAuthType {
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

extension OryContracts2.Projects.Eventstreams.Request.Replace.Status {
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

extension OryContracts2.Projects.Eventstreams.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sns": .sns
            case "https": .https
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sns: "sns"
        case .https: "https"
        case .other(let value): value
        }
    }
}

extension OryContracts2.Projects.Eventstreams.Request.Replace {
    public enum HttpsAuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case apiKey
        case bearer
        case other(String)
    }
}

extension OryContracts2.Projects.Eventstreams.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}

extension OryContracts2.Projects.Eventstreams.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sns
        case https
        case other(String)
    }
}
