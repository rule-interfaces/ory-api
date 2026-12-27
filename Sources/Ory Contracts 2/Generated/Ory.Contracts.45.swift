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
    public struct Browser: Browser.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: OryContracts2.SelfService.Settings.Browser.Request.GetQuery,
                _ headers: OryContracts2.SelfService.Settings.Browser.Request.GetHeaders
            ) async throws(Ory.Failure) -> Ory.SettingsFlow
        }
    }
}

extension OryContracts2.SelfService.Settings.Browser: HTTP.Interface {}

extension OryContracts2.SelfService.Settings.Browser.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/settings/browser"
        HTTP.Query.form(OryContracts2.SelfService.Settings.Browser.Request.GetQuery.self)
        HTTP.Header.record(OryContracts2.SelfService.Settings.Browser.Request.GetHeaders.self)
    }
}

extension OryContracts2.SelfService.Settings.Browser {
    public enum Request {}
}

extension OryContracts2.SelfService.Settings.Browser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var returnTo: String?
        public var organization: String?

        public init(returnTo: String? = nil, organization: String? = nil) {
            self.returnTo = returnTo
            self.organization = organization
        }
    }
}

extension OryContracts2.SelfService.Settings.Browser.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}

extension OryContracts2.SelfService.Settings.Browser.Request.GetHeaders {
    public static var names: [String] { ["Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cookie: values.cookie)
    }

    public var values: Values { .init(cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.SelfService.Settings.Browser.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cookie")
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}
