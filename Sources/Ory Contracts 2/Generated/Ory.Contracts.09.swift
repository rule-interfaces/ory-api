public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Ory_Types

extension OryContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var eventstreams: OryContracts2.Projects.Eventstreams { get }
            var opl: OryContracts2.Projects.Opl { get }
            var organizations: OryContracts2.Projects.Organizations { get }
            var revision: OryContracts2.Projects.Revision { get }
            var members: OryContracts2.Projects.Members { get }
            var tokens: OryContracts2.Projects.Tokens { get }
            func list() async throws(Ory.Failure) -> [Ory.ProjectMetadata]
            func create(_ request: OryContracts2.Projects.Request.Create) async throws(Ory.Failure) -> Ory.Project
            func get(projectId: String) async throws(Ory.Failure) -> Ory.Project
            func replace(projectId: String, _ request: OryContracts2.Projects.Request.Replace) async throws(Ory.Failure) -> Ory.SuccessfulProjectUpdate
            func update(projectId: String, _ request: [Ory.JsonPatch]) async throws(Ory.Failure) -> Ory.SuccessfulProjectUpdate
            func delete(projectId: String) async throws(Ory.Failure)
        }
    }
}

extension OryContracts2.Projects: HTTP.Interface {}

extension OryContracts2.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects"
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "projects"
        HTTP.Body.json(OryContracts2.Projects.Request.Create.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects"
        \.projectId
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "projects"
        \.projectId
        HTTP.Body.json(OryContracts2.Projects.Request.Replace.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "projects"
        \.projectId
        HTTP.Body.json([Ory.JsonPatch].self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "projects"
        \.projectId
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts2.Projects {
    public enum Request {}
}

extension OryContracts2.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var environment: OryContracts2.Projects.Request.Create.Environment
        public var name: String
        public var homeRegion: OryContracts2.Projects.Request.Create.HomeRegion?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            environment: OryContracts2.Projects.Request.Create.Environment,
            name: String,
            homeRegion: OryContracts2.Projects.Request.Create.HomeRegion? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.environment = environment
            self.name = name
            self.homeRegion = homeRegion
            self.workspaceId = workspaceId
        }
    }
}

extension OryContracts2.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var corsAdmin: Ory.ProjectCors
        public var corsPublic: Ory.ProjectCors
        public var name: String
        public var organizations: [Ory.BasicOrganization]
        public var services: Ory.ProjectServices

        public init(corsAdmin: Ory.ProjectCors, corsPublic: Ory.ProjectCors, name: String, organizations: [Ory.BasicOrganization], services: Ory.ProjectServices) {
            self.corsAdmin = corsAdmin
            self.corsPublic = corsPublic
            self.name = name
            self.organizations = organizations
            self.services = services
        }
    }
}

extension OryContracts2.Projects.Request.Create.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prod": .prod
            case "stage": .stage
            case "dev": .dev
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prod: "prod"
        case .stage: "stage"
        case .dev: "dev"
        case .other(let value): value
        }
    }
}

extension OryContracts2.Projects.Request.Create.HomeRegion {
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

extension OryContracts2.Projects.Request.Create {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prod
        case stage
        case dev
        case other(String)
    }
}

extension OryContracts2.Projects.Request.Create {
    public enum HomeRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
