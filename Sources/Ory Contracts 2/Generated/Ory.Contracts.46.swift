import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ory_Types

extension OryContracts2.SelfService.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flows: Flows.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: OryContracts2.SelfService.Settings.Flows.Request.GetQuery,
                _ headers: OryContracts2.SelfService.Settings.Flows.Request.GetHeaders
            ) async throws(Ory.Failure) -> Ory.SettingsFlow
        }
    }
}

extension OryContracts2.SelfService.Settings.Flows: HTTP.Interface {}

extension OryContracts2.SelfService.Settings.Flows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/settings/flows"
        HTTP.Query.form(OryContracts2.SelfService.Settings.Flows.Request.GetQuery.self)
        HTTP.Header.record(OryContracts2.SelfService.Settings.Flows.Request.GetHeaders.self)
    }
}

extension OryContracts2.SelfService.Settings.Flows {
    public enum Request {}
}

extension OryContracts2.SelfService.Settings.Flows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OryContracts2.SelfService.Settings.Flows.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xSessionToken: String?
        public var cookie: String?

        public init(xSessionToken: String? = nil, cookie: String? = nil) {
            self.xSessionToken = xSessionToken
            self.cookie = cookie
        }
    }
}

extension OryContracts2.SelfService.Settings.Flows.Request.GetHeaders {
    public static var names: [String] { ["X-Session-Token", "Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xSessionToken: values.xSessionToken, cookie: values.cookie)
    }

    public var values: Values { .init(xSessionToken: xSessionToken, cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.SelfService.Settings.Flows.Request.GetHeaders {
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
