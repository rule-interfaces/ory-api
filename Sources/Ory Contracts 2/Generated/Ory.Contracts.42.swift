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

extension OryContracts2.SelfService.Registration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flows: Flows.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: OryContracts2.SelfService.Registration.Flows.Request.GetQuery,
                _ headers: OryContracts2.SelfService.Registration.Flows.Request.GetHeaders
            ) async throws(Ory.Failure) -> Ory.RegistrationFlow
        }
    }
}

extension OryContracts2.SelfService.Registration.Flows: HTTP.Interface {}

extension OryContracts2.SelfService.Registration.Flows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "self-service/registration/flows"
        HTTP.Query.form(OryContracts2.SelfService.Registration.Flows.Request.GetQuery.self)
        HTTP.Header.record(OryContracts2.SelfService.Registration.Flows.Request.GetHeaders.self)
    }
}

extension OryContracts2.SelfService.Registration.Flows {
    public enum Request {}
}

extension OryContracts2.SelfService.Registration.Flows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OryContracts2.SelfService.Registration.Flows.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}

extension OryContracts2.SelfService.Registration.Flows.Request.GetHeaders {
    public static var names: [String] { ["Cookie"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cookie: values.cookie)
    }

    public var values: Values { .init(cookie: cookie) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OryContracts2.SelfService.Registration.Flows.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cookie")
        public var cookie: String?

        public init(cookie: String? = nil) {
            self.cookie = cookie
        }
    }
}
