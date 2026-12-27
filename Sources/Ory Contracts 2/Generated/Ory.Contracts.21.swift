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

extension OryContracts2.SelfService.Login {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OryContracts2.SelfService.Login.Api.Request.GetQuery, _ headers: OryContracts2.SelfService.Login.Api.Request.GetHeaders) async throws(Ory.Failure) -> Ory.LoginFlow
        }
    }
}

extension OryContracts2.SelfService.Login.Api: HTTP.Interface {}

extension OryContracts2.SelfService.Login.Api.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/login/api"
        HTTP.Query.form(OryContracts2.SelfService.Login.Api.Request.GetQuery.self)
        HTTP.Header.record(OryContracts2.SelfService.Login.Api.Request.GetHeaders.self)
    }
}

extension OryContracts2.SelfService.Login.Api {
    public enum Request {}
}

extension OryContracts2.SelfService.Login.Api.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var refresh: Bool?
        public var aal: String?
        public var returnSessionTokenExchangeCode: Bool?
        public var returnTo: String?
        public var organization: String?
        public var via: String?
        public var identitySchema: String?

        public init(
            refresh: Bool? = nil,
            aal: String? = nil,
            returnSessionTokenExchangeCode: Bool? = nil,
            returnTo: String? = nil,
            organization: String? = nil,
            via: String? = nil,
            identitySchema: String? = nil
        ) {
            self.refresh = refresh
            self.aal = aal
            self.returnSessionTokenExchangeCode = returnSessionTokenExchangeCode
            self.returnTo = returnTo
            self.organization = organization
            self.via = via
            self.identitySchema = identitySchema
        }
    }
}

extension OryContracts2.SelfService.Login.Api.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xSessionToken: String?

        public init(xSessionToken: String? = nil) {
            self.xSessionToken = xSessionToken
        }
    }
}

extension OryContracts2.SelfService.Login.Api.Request.GetHeaders {
    public static var names: [String] { ["X-Session-Token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xSessionToken: values.xSessionToken)
    }

    public var values: Values { .init(xSessionToken: xSessionToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.SelfService.Login.Api.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Session-Token")
        public var xSessionToken: String?

        public init(xSessionToken: String? = nil) {
            self.xSessionToken = xSessionToken
        }
    }
}
