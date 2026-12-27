import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Ory_Types

extension OryContracts2.SelfService {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logout: Logout.Interface, Sendable {
        public protocol Interface {
            var api: OryContracts2.SelfService.Logout.Api { get }
            var browser: OryContracts2.SelfService.Logout.Browser { get }
            func get(_ query: OryContracts2.SelfService.Logout.Request.GetQuery, _ headers: OryContracts2.SelfService.Logout.Request.GetHeaders) async throws(Ory.Failure)
        }
    }
}

extension OryContracts2.SelfService.Logout: HTTP.Interface {}

extension OryContracts2.SelfService.Logout.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/logout"
        HTTP.Query.form(OryContracts2.SelfService.Logout.Request.GetQuery.self)
        HTTP.Header.record(OryContracts2.SelfService.Logout.Request.GetHeaders.self)
    }
}

extension OryContracts2.SelfService.Logout {
    public enum Request {}
}

extension OryContracts2.SelfService.Logout.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var token: String?
        public var returnTo: String?

        public init(token: String? = nil, returnTo: String? = nil) {
            self.token = token
            self.returnTo = returnTo
        }
    }
}

extension OryContracts2.SelfService.Logout.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}

extension OryContracts2.SelfService.Logout.Request.GetHeaders {
    public static var names: [String] { ["Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cookie: values.cookie)
    }

    public var values: Values { .init(cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.SelfService.Logout.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cookie")
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}
