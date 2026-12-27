public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectMetadata: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: Ory.ProjectMetadata.Environment
        public var homeRegion: Ory.ProjectMetadata.HomeRegion
        public var hosts: [String]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var slug: String
        public var state: Ory.ProjectMetadata.State
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var subscriptionId: String?
        public var subscriptionPlan: String?
        public var workspace: Ory.Workspace?
        public var workspaceId: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: Ory.ProjectMetadata.Environment,
            homeRegion: Ory.ProjectMetadata.HomeRegion,
            hosts: [String],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            slug: String,
            state: Ory.ProjectMetadata.State,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            subscriptionId: String? = nil,
            subscriptionPlan: String? = nil,
            workspace: Ory.Workspace? = nil,
            workspaceId: String? = nil
        ) {
            self.createdAt = createdAt
            self.environment = environment
            self.homeRegion = homeRegion
            self.hosts = hosts
            self.id = id
            self.name = name
            self.slug = slug
            self.state = state
            self.updatedAt = updatedAt
            self.subscriptionId = subscriptionId
            self.subscriptionPlan = subscriptionPlan
            self.workspace = workspace
            self.workspaceId = workspaceId
        }
    }
}

extension Ory.ProjectMetadata.Environment {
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

extension Ory.ProjectMetadata.HomeRegion {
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

extension Ory.ProjectMetadata.State {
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

extension Ory.ProjectMetadata {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prod
        case stage
        case dev
        case other(String)
    }
}

extension Ory.ProjectMetadata {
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

extension Ory.ProjectMetadata {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case halted
        case deleted
        case other(String)
    }
}
