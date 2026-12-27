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
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: OryContracts2.SelfService.Settings.Api.Request.GetQuery,
                _ headers: OryContracts2.SelfService.Settings.Api.Request.GetHeaders
            ) async throws(Ory.Failure) -> Ory.SettingsFlow
        }
    }
}

extension OryContracts2.SelfService.Settings.Api: HTTP.Interface {}

extension OryContracts2.SelfService.Settings.Api.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/settings/api"
        HTTP.Query.form(OryContracts2.SelfService.Settings.Api.Request.GetQuery.self)
        HTTP.Header.record(OryContracts2.SelfService.Settings.Api.Request.GetHeaders.self)
    }
}

extension OryContracts2.SelfService.Settings.Api {
    public enum Request {}
}

extension OryContracts2.SelfService.Settings.Api.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var organization: String?

        public init(organization: String? = nil) {
            self.organization = organization
        }
    }
}

extension OryContracts2.SelfService.Settings.Api.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xSessionToken: String?

        public init(xSessionToken: String? = nil) {
            self.xSessionToken = xSessionToken
        }
    }
}

extension OryContracts2.SelfService.Settings.Api.Request.GetHeaders {
    public static var names: [String] { ["X-Session-Token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xSessionToken: values.xSessionToken)
    }

    public var values: Values { .init(xSessionToken: xSessionToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.SelfService.Settings.Api.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Session-Token")
        public var xSessionToken: String?

        public init(xSessionToken: String? = nil) {
            self.xSessionToken = xSessionToken
        }
    }
}
