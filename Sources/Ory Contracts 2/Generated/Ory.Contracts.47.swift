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

extension OryContracts2.SelfService {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var api: OryContracts2.SelfService.Settings.Api { get }
            var browser: OryContracts2.SelfService.Settings.Browser { get }
            var flows: OryContracts2.SelfService.Settings.Flows { get }
            func update(
                _ query: OryContracts2.SelfService.Settings.Request.UpdateQuery,
                _ headers: OryContracts2.SelfService.Settings.Request.UpdateHeaders,
                _ request: Ory.UpdateSettingsFlowBody
            ) async throws(Ory.Failure) -> Ory.SettingsFlow
        }
    }
}

extension OryContracts2.SelfService.Settings: HTTP.Interface {}

extension OryContracts2.SelfService.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "self-service/settings"
        HTTP.Query.form(OryContracts2.SelfService.Settings.Request.UpdateQuery.self)
        HTTP.Header.record(OryContracts2.SelfService.Settings.Request.UpdateHeaders.self)
        HTTP.Body.json(Ory.UpdateSettingsFlowBody.self)
    }
}

extension OryContracts2.SelfService.Settings {
    public enum Request {}
}

extension OryContracts2.SelfService.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var flow: String

        public init(flow: String) {
            self.flow = flow
        }
    }
}

extension OryContracts2.SelfService.Settings.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xSessionToken: String?
        public var cookie: String?

        public init(xSessionToken: String? = nil, cookie: String? = nil) {
            self.xSessionToken = xSessionToken
            self.cookie = cookie
        }
    }
}

extension OryContracts2.SelfService.Settings.Request.UpdateHeaders {
    public static var names: [String] { ["X-Session-Token", "Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xSessionToken: values.xSessionToken, cookie: values.cookie)
    }

    public var values: Values { .init(xSessionToken: xSessionToken, cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.SelfService.Settings.Request.UpdateHeaders {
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
