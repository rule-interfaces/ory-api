import Coder_Macros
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
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var tokenExchange: OryContracts2.Sessions.TokenExchange { get }
            var whoami: OryContracts2.Sessions.Whoami { get }
            func list(
                _ query: OryContracts2.Sessions.Request.ListQuery,
                _ headers: OryContracts2.Sessions.Request.ListHeaders
            ) async throws(Ory.Failure) -> HTTP.Reply.Message<OryContracts2.Sessions.Reply.ListHeaders, [Ory.Session]>
            func delete(_ headers: OryContracts2.Sessions.Request.DeleteHeaders) async throws(Ory.Failure) -> Ory.DeleteMySessionsCount
            func delete(id: String, _ headers: OryContracts2.Sessions.Request.DeleteIdHeaders) async throws(Ory.Failure)
        }
    }
}

extension OryContracts2.Sessions: HTTP.Interface {}

extension OryContracts2.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sessions"
        HTTP.Query.form(OryContracts2.Sessions.Request.ListQuery.self)
        HTTP.Header.record(OryContracts2.Sessions.Request.ListHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OryContracts2.Sessions.Reply.ListHeaders>, HTTP.Reply.JSON<[Ory.Session].Codec>>, Ory.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OryContracts2.Sessions.Reply.ListHeaders.self), HTTP.Reply.JSON([Ory.Session].coder)), or: Ory.Failure.refusal)
    }
}

extension OryContracts2.Sessions.DeleteHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "sessions"
        HTTP.Header.record(OryContracts2.Sessions.Request.DeleteHeaders.self)
    }
}

extension OryContracts2.Sessions.DeleteId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "sessions"
        \.id
        HTTP.Header.record(OryContracts2.Sessions.Request.DeleteIdHeaders.self)
    }
}

extension OryContracts2.Sessions {
    public enum Request {}
}

extension OryContracts2.Sessions.Request {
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

extension OryContracts2.Sessions.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xSessionToken: String?
        public var cookie: String?

        public init(xSessionToken: String? = nil, cookie: String? = nil) {
            self.xSessionToken = xSessionToken
            self.cookie = cookie
        }
    }
}

extension OryContracts2.Sessions.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xSessionToken: String?
        public var cookie: String?

        public init(xSessionToken: String? = nil, cookie: String? = nil) {
            self.xSessionToken = xSessionToken
            self.cookie = cookie
        }
    }
}

extension OryContracts2.Sessions.Request {
    public struct DeleteIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xSessionToken: String?
        public var cookie: String?

        public init(xSessionToken: String? = nil, cookie: String? = nil) {
            self.xSessionToken = xSessionToken
            self.cookie = cookie
        }
    }
}

extension OryContracts2.Sessions {
    public enum Reply {}
}

extension OryContracts2.Sessions.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OryContracts2.Sessions.Request.ListHeaders {
    public static var names: [String] { ["X-Session-Token", "Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xSessionToken: values.xSessionToken, cookie: values.cookie)
    }

    public var values: Values { .init(xSessionToken: xSessionToken, cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.Sessions.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Session-Token")
        public var xSessionToken: String?
        @Named("Cookie")
        public var cookie: String?

        public init(xSessionToken: String? = nil, cookie: String? = nil) {
            self.xSessionToken = xSessionToken
            self.cookie = cookie
        }
    }
}

extension OryContracts2.Sessions.Reply.ListHeaders {
    public static var names: [String] { ["link"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.Sessions.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var link: String?

        public init(link: String? = nil) {
            self.link = link
        }
    }
}

extension OryContracts2.Sessions.Request.DeleteHeaders {
    public static var names: [String] { ["X-Session-Token", "Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xSessionToken: values.xSessionToken, cookie: values.cookie)
    }

    public var values: Values { .init(xSessionToken: xSessionToken, cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.Sessions.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Session-Token")
        public var xSessionToken: String?
        @Named("Cookie")
        public var cookie: String?

        public init(xSessionToken: String? = nil, cookie: String? = nil) {
            self.xSessionToken = xSessionToken
            self.cookie = cookie
        }
    }
}

extension OryContracts2.Sessions.Request.DeleteIdHeaders {
    public static var names: [String] { ["X-Session-Token", "Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xSessionToken: values.xSessionToken, cookie: values.cookie)
    }

    public var values: Values { .init(xSessionToken: xSessionToken, cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.Sessions.Request.DeleteIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Session-Token")
        public var xSessionToken: String?
        @Named("Cookie")
        public var cookie: String?

        public init(xSessionToken: String? = nil, cookie: String? = nil) {
            self.xSessionToken = xSessionToken
            self.cookie = cookie
        }
    }
}
