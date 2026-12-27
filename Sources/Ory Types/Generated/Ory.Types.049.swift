public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var environment: Ory.Project.Environment
        public var homeRegion: Ory.Project.HomeRegion
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var organizations: [Ory.BasicOrganization]
        public var revisionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var services: Ory.ProjectServices
        public var slug: String
        public var state: Ory.Project.State
        public var corsAdmin: Ory.ProjectCors?
        public var corsPublic: Ory.ProjectCors?
        public var workspaceId: String?

        public init(
            environment: Ory.Project.Environment,
            homeRegion: Ory.Project.HomeRegion,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            organizations: [Ory.BasicOrganization],
            revisionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            services: Ory.ProjectServices,
            slug: String,
            state: Ory.Project.State,
            corsAdmin: Ory.ProjectCors? = nil,
            corsPublic: Ory.ProjectCors? = nil,
            workspaceId: String? = nil
        ) {
            self.environment = environment
            self.homeRegion = homeRegion
            self.id = id
            self.name = name
            self.organizations = organizations
            self.revisionId = revisionId
            self.services = services
            self.slug = slug
            self.state = state
            self.corsAdmin = corsAdmin
            self.corsPublic = corsPublic
            self.workspaceId = workspaceId
        }
    }
}

extension Ory.Project.Environment {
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

extension Ory.Project.HomeRegion {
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

extension Ory.Project.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "halted": .halted
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .halted: "halted"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Ory.Project {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prod
        case stage
        case dev
        case other(String)
    }
}

extension Ory.Project {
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

extension Ory.Project {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case halted
        case deleted
        case other(String)
    }
}
