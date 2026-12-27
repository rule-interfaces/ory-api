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

extension OryContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OryContracts2.Schemas.Request.ListQuery) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts2.Schemas.Reply.ListHeaders, [Ory.IdentitySchemaContainer]>
            func get(id: String) async throws(Ory.Failure) -> JSON
        }
    }
}

extension OryContracts2.Schemas: HTTP.Interface {}

extension OryContracts2.Schemas.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "schemas"
        HTTP.Query.form(OryContracts2.Schemas.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OryContracts2.Schemas.Reply.ListHeaders>, HTTP.Reply.JSON<[Ory.IdentitySchemaContainer].Codec>>, Ory.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OryContracts2.Schemas.Reply.ListHeaders.self), HTTP.Reply.JSON([Ory.IdentitySchemaContainer].coder)), or: Ory.Failure.refusal)
    }
}

extension OryContracts2.Schemas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "schemas"
        \.id
    }
}

extension OryContracts2.Schemas {
    public enum Request {}
}

extension OryContracts2.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var pageSize: Int64?
        public var pageToken: String?

        public init(perPage: Int64? = nil, page: Int64? = nil, pageSize: Int64? = nil, pageToken: String? = nil) {
            self.perPage = perPage
            self.page = page
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension OryContracts2.Schemas {
    public enum Reply {}
}

extension OryContracts2.Schemas.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OryContracts2.Schemas.Reply.ListHeaders {
    public static var names: [String] { ["link"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.Schemas.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}
