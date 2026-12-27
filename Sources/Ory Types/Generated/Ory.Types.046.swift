public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Ory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectMember: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var emailVerified: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var role: Ory.ProjectMember.Role
        public var breakGlass: Bool?
        public var organizationId: String?
        public var source: Ory.ProjectMember.Source?

        public init(
            email: String,
            emailVerified: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            role: Ory.ProjectMember.Role,
            breakGlass: Bool? = nil,
            organizationId: String? = nil,
            source: Ory.ProjectMember.Source? = nil
        ) {
            self.email = email
            self.emailVerified = emailVerified
            self.id = id
            self.name = name
            self.role = role
            self.breakGlass = breakGlass
            self.organizationId = organizationId
            self.source = source
        }
    }
}

extension Ory.ProjectMember.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "developer": .developer
            case "viewer": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .developer: "developer"
        case .viewer: "viewer"
        case .other(let value): value
        }
    }
}

extension Ory.ProjectMember.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "project": .project
            case "workspace": .workspace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .project: "project"
        case .workspace: "workspace"
        case .other(let value): value
        }
    }
}

extension Ory.ProjectMember {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case developer
        case viewer
        case other(String)
    }
}

extension Ory.ProjectMember {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case project
        case workspace
        case other(String)
    }
}
