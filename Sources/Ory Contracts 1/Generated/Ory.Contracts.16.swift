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
public import Ory_Types

extension OryContracts1.Admin.Identities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: OryContracts1.Admin.Identities.Sessions.Request.ListQuery
            ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts1.Admin.Identities.Sessions.Reply.ListHeaders, [Ory.Session]>
            func delete(id: String) async throws(Ory.Failure)
        }
    }
}

extension OryContracts1.Admin.Identities.Sessions: HTTP.Interface {}

extension OryContracts1.Admin.Identities.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/identities"
        \.id
        "sessions"
        HTTP.Query.form(OryContracts1.Admin.Identities.Sessions.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OryContracts1.Admin.Identities.Sessions.Reply.ListHeaders>, HTTP.Reply.JSON<[Ory.Session].Codec>>,
            Ory.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OryContracts1.Admin.Identities.Sessions.Reply.ListHeaders.self), HTTP.Reply.JSON([Ory.Session].coder)), or: Ory.Failure.refusal)
    }
}

extension OryContracts1.Admin.Identities.Sessions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/identities"
        \.id
        "sessions"
    }
}

extension OryContracts1.Admin.Identities.Sessions {
    public enum Request {}
}

extension OryContracts1.Admin.Identities.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var pageSize: Int64?
        public var pageToken: String?
        public var active: Bool?

        public init(perPage: Int64? = nil, page: Int64? = nil, pageSize: Int64? = nil, pageToken: String? = nil, active: Bool? = nil) {
            self.perPage = perPage
            self.page = page
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.active = active
        }
    }
}

extension OryContracts1.Admin.Identities.Sessions {
    public enum Reply {}
}

extension OryContracts1.Admin.Identities.Sessions.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OryContracts1.Admin.Identities.Sessions.Reply.ListHeaders {
    public static var names: [String] { ["link"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts1.Admin.Identities.Sessions.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}
