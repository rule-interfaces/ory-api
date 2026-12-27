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

extension OryContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            var projects: OryContracts3.Workspaces.Projects { get }
            var tokens: OryContracts3.Workspaces.Tokens { get }
            func list(_ query: OryContracts3.Workspaces.Request.ListQuery) async throws(Ory.Failure) -> Ory.ListWorkspaces
            func create(_ request: OryContracts3.Workspaces.Request.Create) async throws(Ory.Failure) -> Ory.Workspace
            func get(workspace: String) async throws(Ory.Failure) -> Ory.Workspace
            func replace(workspace: String, _ request: OryContracts3.Workspaces.Request.Replace) async throws(Ory.Failure) -> Ory.Workspace
        }
    }
}

extension OryContracts3.Workspaces: HTTP.Interface {}

extension OryContracts3.Workspaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "workspaces"
        HTTP.Query.form(OryContracts3.Workspaces.Request.ListQuery.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts3.Workspaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "workspaces"
        HTTP.Body.json(OryContracts3.Workspaces.Request.Create.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts3.Workspaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "workspaces"
        \.workspace
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts3.Workspaces.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "workspaces"
        \.workspace
        HTTP.Body.json(OryContracts3.Workspaces.Request.Replace.self)
        HTTP.Target.Origin("https://api.console.ory.com")
    }
}

extension OryContracts3.Workspaces {
    public enum Request {}
}

extension OryContracts3.Workspaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension OryContracts3.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension OryContracts3.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var accessPolicy: OryContracts3.Workspaces.Request.Replace.AccessPolicy?

        public init(name: String, accessPolicy: OryContracts3.Workspaces.Request.Replace.AccessPolicy? = nil) {
            self.name = name
            self.accessPolicy = accessPolicy
        }
    }
}

extension OryContracts3.Workspaces.Request.Replace.AccessPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHECK_ORGANIZATION_AND_WORKSPACE_MEMBERSHIP": .checkOrganizationAndWorkspaceMembership
            case "CHECK_ACCESS_PERMISSION": .checkAccessPermission
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checkOrganizationAndWorkspaceMembership: "CHECK_ORGANIZATION_AND_WORKSPACE_MEMBERSHIP"
        case .checkAccessPermission: "CHECK_ACCESS_PERMISSION"
        case .other(let value): value
        }
    }
}

extension OryContracts3.Workspaces.Request.Replace {
    public enum AccessPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checkOrganizationAndWorkspaceMembership
        case checkAccessPermission
        case other(String)
    }
}
