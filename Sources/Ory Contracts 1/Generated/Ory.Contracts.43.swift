public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ory_Types

extension OryContracts1.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var extend: OryContracts1.Admin.Sessions.Extend { get }
            func list(_ query: OryContracts1.Admin.Sessions.Request.ListQuery) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Admin.Sessions.Reply.ListHeaders, [Ory.Session]>
            func manage(_ request: OryContracts1.Admin.Sessions.Request.Manage) async throws(Ory.Failure) -> Ory.ManageSessionsResponse
            func get(id: String, _ query: OryContracts1.Admin.Sessions.Request.GetQuery) async throws(Ory.Failure) -> Ory.Session
            func delete(id: String) async throws(Ory.Failure)
        }
    }
}

extension OryContracts1.Admin.Sessions: HTTP.Interface {}

extension OryContracts1.Admin.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/sessions"
        HTTP.Query.form(OryContracts1.Admin.Sessions.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OryContracts1.Admin.Sessions.Reply.ListHeaders>, HTTP.Reply.JSON<[Ory.Session].Codec>>, Ory.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OryContracts1.Admin.Sessions.Reply.ListHeaders.self), HTTP.Reply.JSON([Ory.Session].coder)), or: Ory.Failure.refusal)
    }
}

extension OryContracts1.Admin.Sessions.Manage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/sessions"
        HTTP.Body.json(OryContracts1.Admin.Sessions.Request.Manage.self)
    }
}

extension OryContracts1.Admin.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/sessions"
        \.id
        HTTP.Query.form(OryContracts1.Admin.Sessions.Request.GetQuery.self)
    }
}

extension OryContracts1.Admin.Sessions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/sessions"
        \.id
    }
}

extension OryContracts1.Admin.Sessions {
    public enum Request {}
}

extension OryContracts1.Admin.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var pageToken: String?
        public var active: Bool?
        public var expand: [OryContracts1.Admin.Sessions.Request.ListQuery.Expand]?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, active: Bool? = nil, expand: [OryContracts1.Admin.Sessions.Request.ListQuery.Expand]? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.active = active
            self.expand = expand
        }
    }
}

extension OryContracts1.Admin.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Manage: Hashable, Sendable, JSON.Coded {
        public var action: OryContracts1.Admin.Sessions.Request.Manage.Action
        public var identities: [String]?
        public var sessions: [String]?

        public init(action: OryContracts1.Admin.Sessions.Request.Manage.Action, identities: [String]? = nil, sessions: [String]? = nil) {
            self.action = action
            self.identities = identities
            self.sessions = sessions
        }
    }
}

extension OryContracts1.Admin.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: [OryContracts1.Admin.Sessions.Request.GetQuery.Expand]?

        public init(expand: [OryContracts1.Admin.Sessions.Request.GetQuery.Expand]? = nil) {
            self.expand = expand
        }
    }
}

extension OryContracts1.Admin.Sessions {
    public enum Reply {}
}

extension OryContracts1.Admin.Sessions.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OryContracts1.Admin.Sessions.Request.ListQuery.Expand {
    public var description: String { rawValue }
}

extension OryContracts1.Admin.Sessions.Request.ListQuery {
    public enum Expand: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case identity
        case devices
    }
}

extension OryContracts1.Admin.Sessions.Reply.ListHeaders {
    public static var names: [String] { ["link"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts1.Admin.Sessions.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OryContracts1.Admin.Sessions.Request.Manage.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disable": .disable
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "disable"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension OryContracts1.Admin.Sessions.Request.Manage {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case delete
        case other(String)
    }
}

extension OryContracts1.Admin.Sessions.Request.GetQuery.Expand {
    public var description: String { rawValue }
}

extension OryContracts1.Admin.Sessions.Request.GetQuery {
    public enum Expand: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case identity
        case devices
    }
}
