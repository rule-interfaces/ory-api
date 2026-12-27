public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var onboardingPortalLinks: OryContracts2.Projects.Organizations.OnboardingPortalLinks { get }
            func list(projectId: String, _ query: OryContracts2.Projects.Organizations.Request.ListQuery) async throws(Ory.Failure) -> Ory.ListOrganizationsResponse
            func create(projectId: String, _ request: OryContracts2.Projects.Organizations.Request.Create) async throws(Ory.Failure) -> Ory.Organization
            func get(projectId: String, organizationId: String) async throws(Ory.Failure) -> Ory.GetOrganizationResponse
            func replace(projectId: String, organizationId: String, _ request: OryContracts2.Projects.Organizations.Request.Replace) async throws(Ory.Failure) -> Ory.Organization
            func delete(projectId: String, organizationId: String) async throws(Ory.Failure)
        }
    }
}

extension OryContracts2.Projects.Organizations: HTTP.Interface {}

extension OryContracts2.Projects.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects"
        \.projectId
        "organizations"
        HTTP.Query.form(OryContracts2.Projects.Organizations.Request.ListQuery.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Organizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "projects"
        \.projectId
        "organizations"
        HTTP.Body.json(OryContracts2.Projects.Organizations.Request.Create.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects"
        \.projectId
        "organizations"
        \.organizationId
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Organizations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "projects"
        \.projectId
        "organizations"
        \.organizationId
        HTTP.Body.json(OryContracts2.Projects.Organizations.Request.Replace.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Organizations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "projects"
        \.projectId
        "organizations"
        \.organizationId
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Organizations {
    public enum Request {}
}

extension OryContracts2.Projects.Organizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var pageToken: String?
        public var domain: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, domain: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.domain = domain
        }
    }
}

extension OryContracts2.Projects.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var defaultRegion: OryContracts2.Projects.Organizations.Request.Create.DefaultRegion?
        public var domains: [String]?
        public var label: String?
        public var sessionLifespan: String?

        public init(defaultRegion: OryContracts2.Projects.Organizations.Request.Create.DefaultRegion? = nil, domains: [String]? = nil, label: String? = nil, sessionLifespan: String? = nil) {
            self.defaultRegion = defaultRegion
            self.domains = domains
            self.label = label
            self.sessionLifespan = sessionLifespan
        }
    }
}

extension OryContracts2.Projects.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultRegion: OryContracts2.Projects.Organizations.Request.Replace.DefaultRegion?
        public var domains: [String]?
        public var label: String?
        public var sessionLifespan: String?

        public init(defaultRegion: OryContracts2.Projects.Organizations.Request.Replace.DefaultRegion? = nil, domains: [String]? = nil, label: String? = nil, sessionLifespan: String? = nil) {
            self.defaultRegion = defaultRegion
            self.domains = domains
            self.label = label
            self.sessionLifespan = sessionLifespan
        }
    }
}

extension OryContracts2.Projects.Organizations.Request.Create.DefaultRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu-central": .euCentral
            case "asia-northeast": .asiaNortheast
            case "us-east": .usEast
            case "us-west": .usWest
            case "eu": .eu
            case "asia": .asia
            case "us": .us
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .euCentral: "eu-central"
        case .asiaNortheast: "asia-northeast"
        case .usEast: "us-east"
        case .usWest: "us-west"
        case .eu: "eu"
        case .asia: "asia"
        case .us: "us"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension OryContracts2.Projects.Organizations.Request.Create {
    public enum DefaultRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euCentral
        case asiaNortheast
        case usEast
        case usWest
        case eu
        case asia
        case us
        case global
        case other(String)
    }
}

extension OryContracts2.Projects.Organizations.Request.Replace.DefaultRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu-central": .euCentral
            case "asia-northeast": .asiaNortheast
            case "us-east": .usEast
            case "us-west": .usWest
            case "eu": .eu
            case "asia": .asia
            case "us": .us
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .euCentral: "eu-central"
        case .asiaNortheast: "asia-northeast"
        case .usEast: "us-east"
        case .usWest: "us-west"
        case .eu: "eu"
        case .asia: "asia"
        case .us: "us"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension OryContracts2.Projects.Organizations.Request.Replace {
    public enum DefaultRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euCentral
        case asiaNortheast
        case usEast
        case usWest
        case eu
        case asia
        case us
        case global
        case other(String)
    }
}
